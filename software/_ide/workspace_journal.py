# 2026-05-09T23:31:16.931477656
import vitis

client = vitis.create_client()
client.set_workspace(path="software")

comp = client.get_component(name="software")
comp.build()

