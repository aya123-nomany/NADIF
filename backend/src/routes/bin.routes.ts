import { Router } from 'express';
import { PrismaClient } from '@prisma/client';

const router = Router();
const prisma = new PrismaClient();

// Get all smart bins
router.get('/', async (req, res) => {
  try {
    const bins = await prisma.smartBin.findMany();
    res.json(bins);
  } catch (error) {
    res.status(500).json({ message: 'Server error', error });
  }
});

// Get bin by ID
router.get('/:id', async (req, res) => {
  try {
    const bin = await prisma.smartBin.findUnique({
      where: { id: req.params.id }
    });
    if (!bin) return res.status(404).json({ message: 'Bin not found' });
    res.json(bin);
  } catch (error) {
    res.status(500).json({ message: 'Server error', error });
  }
});

export default router;
