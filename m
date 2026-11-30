Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041527;
	b=Rh7IHh+VLrfZ1TdmaMkEgZDrzIjFXMoNNuCjUdUUiMF5rYrwQ6FXwiAi3P9Z2X58+dlx
	 48POut0c7Pca53NmNGLC5FLWaF7lJnsIc7KDHoyQWpSS83DZucLQy5fn0XsAjpvcj2PPo
	 a38I+YN0+6L6QcKUMnfUYJ5SISvrn6DIrqzqUv+iLlDICjNYVARc2Pl1WReXUNc3CLT9x
	 mAY7uveheYGcZhSGfskrxRzYpPoyFq7bMAprnwoMpILNGA1DFceUKgdi8m6wSuU9QyT68
	 S15maJf23sE6q/7EBjExvbzs5S39Tpp0O5ducC1Ax7NawKirrLGxj3Ff9DC8gXmlwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041527;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=RUPOxNZGgJnM/9IzsI8bkG5jR100ApfmEHzH4cteHxo=;
	b=WxMu9DlUt96rs9SpBXYVsoFZSvAammeQE8GJWc9WSazoDgCs9c1Op3yHpvqynPO+/y4a
	 S+YirtY4VYz/cwQAj0P8WJd3ohoF9LAa9vO8zHIn73g+1elMkwmTZsgNbU8aoAztchU0G
	 ZBNHEQmih/ngn4uC1e9p9OpzWMpvJTOYYC57qgnXzDabquZ0AYEH+RaOv22c0P6OStNDK
	 brLe8ss07SAL4KnuZQPylOAXC37KrPusb7VvYgwzPxM6HfXrA6glMzGP8H1chCM+pH/If
	 zG/bHmA/1G+Mnvb/+loWOEkvANf7w57hPJxmSJLPPU8esjPlyunmrm9pXWbtdmQ/DKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC757606A31C
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796041527;
	bh=RUPOxNZGgJnM/9IzsI8bkG5jR100ApfmEHzH4cteHxo=;
	h=Subject:From:To:Date;
	b=h4dWwkC0/q1Ch0sDoSBDRGkDgVchu7DO+BGU/HtnNlzpeLswl6K9Z7I1ta/8LvkHP
	 cerebL9U3sXOrrZbPUDV03o5trZ8bRgnd7tnaEcYe4YUOaiS8Ykz/iv02jla/zIRhn
	 Y/h9YWsGraR/L9pbPQCDKxRWzGurMaZmIMYc0ATzOKPiCVgdFYBcxXYcAUeiAxjsOV
	 OsOpPHpmTy03PVlrvO2q6lsYwBJdTz6VxXBpTVdVEoHhDg2KsGC6GQn+oxB8e1pNJU
	 8DOxG6rduFCrdk9FAjwxoqcWstLEoY2DB6Z7z2yPIf94640OM8LkDpqpxZZ3NjJ6f5
	 ojQ8aH16w5V7Q==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2048B1F00897
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:25:27 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EE108392E9EA
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:25:26 +0000 (UTC)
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
Subject: Linux kernel 7.3.7 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 30 Nov 2026 12:25:25 +0000
Message-Id: <20261130122525.release-7.3.7@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.3.7
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.7.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.7.xz

Linux kernel version 7.3.7 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.7.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.7.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.7.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v7.3.7/v7.3.6

