import bcryptjs from 'bcryptjs';

const SALT_ROUNDS = 10;

export const hashPassword = async (password) => {
  try {
    const salt = await bcryptjs.genSalt(SALT_ROUNDS);
    const hash = await bcryptjs.hash(password, salt);
    return hash;
  } catch (error) {
    throw new Error('Erro ao criptografar senha');
  }
};

export const comparePassword = async (password, hash) => {
  try {
    return await bcryptjs.compare(password, hash);
  } catch (error) {
    throw new Error('Erro ao comparar senhas');
  }
};
