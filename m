Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834918;
	b=tiQarBQAf9M2XQZac1BkhvS87BRtYil5fqyvqQBsjLHioQEGodS3FrZHOqDVKA9CtdWN
	 rd0lYJcluQydr/F/tDMscRteIUKyRYYAQTbNTxZkRIvobhYudI1K/Mzci/PpzN5oZ6xcD
	 yxr6DM9b9YRW4qkUkhaymZpxdByL0iLw3k2lHIWYxrg3tth0p34+OChVQ9po6gAWZbFfv
	 V3eHwL2qms4J3fy1tthTu9TMCI+lF6y62Y3Ee/YJMnY4WHINFfes5A4Q8ttvsLLn+6NGU
	 kA49+JHx6XJaH8W6sMxfc7juYFSqwP3ovpu+T6cw0f4Lh0AwfvOHR93ZDTQ6NyzLnYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834918;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=BsvwvRFM0KY0tLxxTCaDik9lYp28KeiiiKhOjdQb4cM=;
	b=VKeOXyd4y3JOWkwyZvites9PPW6jTv8x1C5c4oLlbgjGSndy0VOoZ8iec9VOEDpix2yB
	 pj4sMHVohlFnTJY2gy5WF4U/mtVwY2ZlmYm4z4/QsWE6HqVpuv3AjfVpg6miKAbREN4z8
	 iZ+ZNUdkPJ23lfZZUwZHBqzYHXXShoixdeBKz+vmu4g0Ap8yE0WTcXdjgXN4Z2U4RA6cN
	 BCUciuMnQf8pp532WzJZ7xCOzP9U6C8BQ/dhogF71qlDeSCMUbUy8G/51GgrXRMab+3m2
	 22/HFqD017sEJrDjWMpgh8hBXems8a4FroxaiRCnkbTH11/t2BGr/96A8DrE8688Fyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7655D606A31A
	for <linux-kernel-announce@vger.kernel.org>; Mon, 21 Dec 2026 06:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797834918;
	bh=BsvwvRFM0KY0tLxxTCaDik9lYp28KeiiiKhOjdQb4cM=;
	h=Subject:From:To:Date;
	b=hzDWSRKM/HfW908Ecfbg5nOnVev5QchEcqiz2wk1lBnfSXErQGi4WFU6qIaKDZbNi
	 7xC/q7CTaIfxnHusVr22BNmgo6PbFYRBaFJuW3fMOEADCdqZfv0Dh38TZsUKPMg1M1
	 K+60Wgox9oGDT840INi+78OsXy0LYFf6goBgRcPdPEktYXKVqA6yi9TyCLr1P5KXkW
	 /ofn7QvOhPis+xr5wxFLm53ewSt4Z4RewGHQVkqoQ8wvv/UTRAEPhO5EpIBD6Kp2t1
	 gw4hzXCWl3j/Oy79iCIzMxvE1RIkhLs4ctldLJC/d4lbQSDuS0B9H+opBRA/9s+C/D
	 LCYgG4pT3YJgg==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2005D1F000D9
	for <linux-kernel-announce@vger.kernel.org>; Mon, 21 Dec 2026 06:35:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EC4B83AAA0D2
	for <linux-kernel-announce@vger.kernel.org>; Mon, 21 Dec 2026 06:35:17 +0000 (UTC)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel-announce@vger.kernel.org
List-Id: <linux-kernel-announce.vger.kernel.org>
List-Post: <mailto:linux-kernel-announce@vger.kernel.org>
List-Help: <mailto:linux-kernel-announce+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel-announce+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel-announce+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel-announce+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: Linux kernel 7.4 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 21 Dec 2026 06:35:16 +0000
Message-Id: <20261221063516.release-7.4@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.4
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.4.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.4.xz

Linux kernel version 7.4 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.4.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.4.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.4.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/torvalds/ds/v7.4/v7.3

