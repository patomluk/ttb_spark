def simpleCipher(encrypted: str, k: int) -> str:
    decrypted = ""
    for char in encrypted: # [cite: 107]
        # Find the 0-25 index of the character
        char_index = ord(char) - ord('A')
        
        # Shift backwards by k and wrap around using modulo 26
        shifted_index = (char_index - k) % 26
        
        # Convert back to ASCII character
        decrypted += chr(shifted_index + ord('A'))
        
    return decrypted

print(simpleCipher('VTAOG', 2)) 
