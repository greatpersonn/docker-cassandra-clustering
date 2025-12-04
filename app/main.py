from cassandra.cluster import Cluster
from cassandra import ConsistencyLevel
from cassandra.query import SimpleStatement
import time

# CL = ConsistencyLevel.ONE
CL = ConsistencyLevel.QUORUM

cluster = Cluster(contact_points=['127.0.0.1'], port=9042)
session = cluster.connect("ks3")

stmt = SimpleStatement(
    "UPDATE likes SET count = count + 1 WHERE id = 1",
    consistency_level=CL
)

print("Початок інкрементування")
start = time.time()

for _ in range(10000):
    session.execute(stmt)

end = time.time()
print("Час виконання: ", end - start)
