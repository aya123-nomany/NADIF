import { Request, Response } from 'express';
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

export const createReport = async (req: Request, res: Response) => {
  try {
    const userId = (req as any).user.userId;
    const { type, description, latitude, longitude, imageUrl } = req.body;

    const report = await prisma.report.create({
      data: {
        userId,
        type,
        description,
        latitude,
        longitude,
        imageUrl,
        status: 'PENDING', // البلاغ يبدأ كـ معلق
      },
    });

    res.status(201).json(report);
  } catch (error) {
    res.status(500).json({ message: 'Server error', error });
  }
};

export const updateReportStatus = async (req: Request, res: Response) => {
  try {
    const { id } = req.params;
    const { status } = req.body; // "IN_PROGRESS" or "RESOLVED"

    const report = await prisma.report.update({
      where: { id },
      data: { status },
      include: { user: true }
    });

    // إذا تم تأكيد الحل بصح، نزيدو النقط للمستخدم
    if (status === 'RESOLVED') {
      await prisma.user.update({
        where: { id: report.userId },
        data: {
          points: { increment: 50 } // يربح 50 نقطة عند التأكد من التنظيف
        }
      });
    }

    res.json(report);
  } catch (error) {
    res.status(500).json({ message: 'Server error', error });
  }
};

export const getReports = async (req: Request, res: Response) => {
  try {
    const reports = await prisma.report.findMany({
      include: { user: true },
      orderBy: { createdAt: 'desc' },
    });
    res.json(reports);
  } catch (error) {
    res.status(500).json({ message: 'Server error', error });
  }
};
