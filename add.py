import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def add(a, b):
    logger.info(f"Adding {a} + {b}")
    return a + b

if __name__ == "__main__":
    print(add(2, 3))
