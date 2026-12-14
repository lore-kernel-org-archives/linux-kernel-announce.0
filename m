Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261919;
	b=zV1uGXoY6EP6XXyirAPgB3GH2zxSUJmRMjQwWC0QrQk+fuX2oeLvjF4gzH2IEve1FVVV
	 vrhNl2cx3t72PnFwAtKh6/0pGd5PTMr8x8XNP/M6rAo1nF98KYeJmPFUkf6x8NnQheVih
	 pWJP4FfjwhevbWBEa8prS0VK5mlrt2ba6tYkWOIpqSPVEtcXTxWyLOwOYFLw9BeyRpJPN
	 tcpnj512QrV56z1jqhfAE1464kitiW6wzWK/gLjclHeifOm8YW94qugyftPmD8el0DGeI
	 rXMco1YQpv4sc3GHWA63Wht5RgesGrlaW5rX8tbWfmyX4VNmynEds9sfaQ7+CnPwKhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261919;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=kHh/JsyYWnzprD6ocXjFh6U9I5J1AdKltCsO+3aO3z0=;
	b=XY3D5mFBulNUdRnfqdnw/87n9OLhOin2WbFLiXOSPyg5oRykS2jLix96LvsXJ/qzcJmT
	 tP5J0QOyB+Br7jxqCA9iKeHbIeL+vbTWa+Thefqgq0are8ZJ4E9MWmCcnLpLugk7jwd6P
	 KXlRfFvUD3cSAn2F9oprOESu3QdzycgrSF0m6IzIZUQwQGQ7P5mXVyF1PbWWr4zMT60Cn
	 //GSuxzsCFoNl2UwJElZWyvGE2XgMkig3FzxChuN17Kv7RPQrVvY1MDPE5B7X1VHbVBd1
	 lXHGARMcu9I87ccdjO2VQ20CSUppssUPmjHN5STRUYG0XJfqpr0iXXebxBlj8ZCLmig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B1E606A31D
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797261919;
	bh=kHh/JsyYWnzprD6ocXjFh6U9I5J1AdKltCsO+3aO3z0=;
	h=Subject:From:To:Date;
	b=EHF8VlqVT6ddb5B+tAhL0F5hs0qsHW/ug38DaqAueVkuzShXIuwx3QAL0jdhg8YWr
	 PXqGYzy5VIK2Tx7ggZaw/lMrooXSO5zuCMK1Jmd6Z7WKRXJtK9xZflrN1z+fqxqRMp
	 p14G6MGHjV96b7BpwAhLldOZkD33sfB+1JNPLX6f2ijr1KLOfJ/nXyEFmO2tFq8lHQ
	 IjjpbkTjX04QuScpn1QoaRlfnb99T2ND2jksh47u0Aa/hdRUzq2oRKvXfnOgnU9qoZ
	 B4kxiFMKXDeSDYdNUe1uCnSaj2pgZ8NI85pFQBxxPvSZz8eYajntKHNnLh1qGf5s8t
	 Q13PlwcA1PNhw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF0DE1F00936
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 992423808236
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:18 +0000 (UTC)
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
Subject: Linux kernel 7.3.9 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 14 Dec 2026 15:25:17 +0000
Message-Id: <20261214152517.release-7.3.9@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.3.9
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.9.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.9.xz

Linux kernel version 7.3.9 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.9.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.9.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.9.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v7.3.9/v7.3.8

