module SETCO.VC.Kernel
  ( Bit(..)
  , Nibble(..)
  , Byte(..)
  , Word16(..)
  , Word32(..)
  , bitWidth
  , nibbleWidth
  , byteWidth
  , word16Width
  , word32Width
  , nullNibble
  , nullByte
  , null16
  , null32
  ) where

data Bit = O | I
  deriving (Eq, Show)

data Nibble = N Bit Bit Bit Bit
  deriving (Eq, Show)

data Byte = B Nibble Nibble
  deriving (Eq, Show)

data Word16 = W16 Byte Byte
  deriving (Eq, Show)

data Word32 = W32 Word16 Word16
  deriving (Eq, Show)

bitWidth :: Int
bitWidth = 1

nibbleWidth :: Int
nibbleWidth = 4 * bitWidth

byteWidth :: Int
byteWidth = 2 * nibbleWidth

word16Width :: Int
word16Width = 2 * byteWidth

word32Width :: Int
word32Width = 2 * word16Width

nullNibble :: Nibble
nullNibble = N O O O O

nullByte :: Byte
nullByte = B nullNibble nullNibble

null16 :: Word16
null16 = W16 nullByte nullByte

null32 :: Word32
null32 = W32 null16 null16

