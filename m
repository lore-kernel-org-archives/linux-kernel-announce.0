Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531718;
	b=VvRO2t98OO4D+Ov0hc4hDvH4lE+9l61TNLDt6iSNObpKSXqTBBcs542ylvXEee/NCAEC
	 qyDvKAZ0KVDOU/dX5wMPQzrLPj0SaxdUEXXmPCg7nggPEvu9euGfPG08B/uzCbbESmS4x
	 dU2UpkLXetmY0+3MkKMIeON5bQSm46FAyhUDWnlwkO55+soRMCLlJVPkwccWKnSmMEfx1
	 CRXh/XF5dL8iZ+3hi4vcSAYIpwlsAoFPUA17UlSbbpcaG3tV8bTsT10vAnxmjhWaqC8yV
	 slDk8wqnaE/6qW8LniRoNfo/qFPiACZ7hx9R/0h6oC6T3W/NTCGrB+qVO3NTx5TIm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531718;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=YMq4ESO4YnF4OcACqa+eCGgMWweJoPwCuFAYsdNO0hM=;
	b=j8o9q4hBAD8d5VowCmyW0rNqsRCJ1rrP0pbMjyEO7gM5Ey2GCQsQOQKosqy1fN3PW2U1
	 SqBHGQdQpTCWQSjydaouaEOu5IJCGSDhlwmDIqOF+tGZWX4ixS8/cAi7tgx5/x4CKSoZS
	 pQ+TEe3zxQhUjLKjW+MXeJXQDA01frrzErtr9TYhi6giVHnD35+zR5qVqfrgCg25EZ6tZ
	 wOI3h4eA9X5SJhKCJKhZSE2mNz0YUlg0qhQcrQoYUSUY61WSUrS79aDUL9uYhxGb+Ua92
	 JqX0HMUV3HqThbgiGnJn/sq0J24gVBZ1YDFAcjfUulQm6XawPFZ0gawdZaazz+yQRgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DC4606A31F
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796531718;
	bh=YMq4ESO4YnF4OcACqa+eCGgMWweJoPwCuFAYsdNO0hM=;
	h=Subject:From:To:Date;
	b=glAOv6+H1fNfRc8dHacPNpXnLEIwTk10mhNiS03N7p5Pi8gZ6UkTLya2HSLM/tSRw
	 KoVQWB87kjFZo63sBeZuVclGhI2EKdSL0hPCn3TDqgT5quqpN1CTOaIkzP9+m4YGcj
	 Zp5SeyyB1Ku/xKoICI2Zicc5JeAQayjBUxLCcJq7YVMYBPDerHSn5/nr3USVTTFNpn
	 VscupuisYV2JSyO/d5CYZH1LByusqHtiT+ttjFg6mwqRQT8X7DVPuCQ0wQKsEb0m/Z
	 A9rwvB3RIwVxSqSAjgU1/dQ1m52hIttaJ7x5K3y1W6cor4yUDbyeSUeR8ZhEB6O4h9
	 76PMbr6Ibar7Q==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECED41F0092B
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:35:17 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D61FD3808236
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:35:17 +0000 (UTC)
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
Subject: Linux kernel 7.3.8 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 06 Dec 2026 04:35:16 +0000
Message-Id: <20261206043516.release-7.3.8@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.3.8
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.8.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.8.xz

Linux kernel version 7.3.8 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.8.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.8.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.8.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v7.3.8/v7.3.7

