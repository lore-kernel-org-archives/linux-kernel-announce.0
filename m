Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261923;
	b=SttywCQ0HVVOci+u+8nVVjA2wPyyY1OqcEGyB4bQLQXYWggNDf70TtvMp8WYMvhfU44Y
	 ouII0gWIY26ZWWkdNSOnGOkhQRvNzMTF8n29jt75PjoIk7vgQWHfsHQWXmq7q0XVbzClM
	 Zcfjq5bP50nbFkW0+oz5fUCXPOXvc/LV0yp4tbNjBVSItD/TMQIArQ7tRFOLxXMdb+x2y
	 H8f9iPLKCN0NtVOg+3bsf3X1j/pdArJcQzBvCn2r7NNKqiCGUhifauLp2RnTHXSbjZnMY
	 XEDCQqc3PBt1BehFMQG9N4bKgN9L/3DubAHHcVGyBapNNv3JbfSApuVleL/zFSzo5Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261923;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=sNvcjXqfr/AYU4XlbAq199r9jxrOby8QTC2CkcPaFw8=;
	b=0ri341zqL0YaQiC8geZJzGjWdh0MwiNEKN778983oq05unBOiz4K11LR0QRS13+TKgly
	 41xeHMmUVPHoWFTyTyTMcFLlPfnj4Tf1iEMni7sQK2DUvxMyQmvJp5w22GA4QFDcpxu7M
	 VPmz4ZTFkCckMmj4C9UgtNv6JiUYqBbmJ1zVSpgDrr9tXrveVyP8nb+7wmuQOh17rgvoF
	 wdADmMYbmXL0SSDmOuR6HR2q/m8ZywAZurx+aUlRt2C3xhfrfoykzoawaaXUrrmG8/JF/
	 aBK7kXWy8MQ/Bv34RB/slPOP5yy9oDaXhW485lDhKRivnDutjIE5SKF0lOlCzezVUwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100A0606A331
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797261923;
	bh=sNvcjXqfr/AYU4XlbAq199r9jxrOby8QTC2CkcPaFw8=;
	h=Subject:From:To:Date;
	b=XC9vHkLqiyCj2/bPioJk0ujWnsVmaOP3M/b5QA+Pg0StltQd6YuE8Jt6jYxkhMLrw
	 bt/LH2YcueG66wTIQHsd/dWNXqGzJ23zcjjOhXQYgg9UjBeygaJVrof9kcja13j9gT
	 0I5pcWkDC8k8NHbJgQXUaUKj/D1JwDAGZkp+6GFQ0pezy8O3Uetx5uo9g/cB+ihg2b
	 b9V8DuDk3kzYIHtAKrCQzndWV6FOWPuJbTZb6EasyHfyQLLryhzbk0EVY6KEqczSc8
	 YSci+K/2m3YT2wN1NnkcfD19JyX+5OQIFPozDkOUdfb57itl/6stggr8jjwb7jmyFq
	 mponYGbZ2Uh2g==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7361F00936
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:22 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3AD53808236
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:22 +0000 (UTC)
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
Subject: Linux kernel 6.6.165 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 14 Dec 2026 15:25:21 +0000
Message-Id: <20261214152521.release-6.6.165@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.6.165
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.165.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.165.xz

Linux kernel version 6.6.165 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.165.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.165.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.165.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.6.165/v6.6.164

