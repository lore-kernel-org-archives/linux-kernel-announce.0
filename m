Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531118;
	b=svFZHECzovzuBx2/QQa0s9lHQ8Rs2aY0FYl7UumMJ9KxrmLoEqZ/05U/fU7aUoWuPlyM
	 sxOI63CHtyMb6irAw+HWm+F6M5w4fvFNpUOh+ofIZgGPgorRyx36g8q2BS42uP0j2uWQX
	 ymP+CfhU649aMqpl7Mia8S63i2LGWQVtDssgmR8eVvZztK9zXmvUDNO41gDd9bkKNL5ex
	 gqxTJuSgmEw0FXI7IogRHAqIiJr/rvB0dakOFuAJtI54Zf9vOWJZT6oJ5glcJlIdMg0zR
	 UIwBSUa7mkNoU+5yBv0df5VgPhCMdf2R63ZrQRIIrkEXY5GRvfW6ARQHJ642jjGxxsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531118;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=UKXKw0kmN3sKzs0aek6s67g07ClVdCkPp/ePmhrmBn0=;
	b=US3/GLnMTYnRQFprazRFrTbwV1gkK8k8oCFLUJNN3pMZkuKTuAKeGWWh4Xsi7OOLxIdP
	 QIWPITcbA5X4LQ+YA3MSTDjYyMd7XFOOlgThwPz8ApYBwqt0tf8SApLuufo92gba7PLDj
	 /sqkSLZdHbaJp5cplEIVuu1k5E5vlavMZio/SIBRcT6jof1h++SZm97ZmqKTHj+/0gcxM
	 bxkilcopzQ4js/KU38QezbhLWQ65saMngJ28sifeBtjYRdHTF/Po/XLeXePsimzFuAh+G
	 5JVdLjdmxFePFm6RxZ8Ha1P2PbhOiJ9wHeAq0jOoSLwqOZPIBazoU0PM/YamJW/99eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F03E606A31F
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796531118;
	bh=UKXKw0kmN3sKzs0aek6s67g07ClVdCkPp/ePmhrmBn0=;
	h=Subject:From:To:Date;
	b=xHFJbBPwurMUfEOm242URPhfxa8+U08u+nxP/YTwKIkIIs3cX4snTAnbRYEKrwPMz
	 3pWyn2p3P4ItEGJf0yvkraavA/J1AT5EYEBEza/yqA07dI8uvSY10Ot9E6IIB0SZ3t
	 TUB2NlTqD6Q/Z/T4xUNCUGRL0ixEjXdvCrhFp+EzVvDBHuR+LkPjNM4sCFp9NnqlFo
	 D06+c4fj0EQX5WDMh+TMqPzNQzdVPMbSt0e1iJ548NEeN3+9aWpirqWJJWoCJKVP/5
	 pn1/PUaabyFgRNyMGJLI/atenS3SlZLrLQUf5q0h3X+n+NZlSwlxlSOTU0NVPdUU9b
	 8XYZlC1QXjjIw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082971F0092B
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D64173808236
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:17 +0000 (UTC)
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
Subject: Linux kernel 6.12.121 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 06 Dec 2026 04:25:16 +0000
Message-Id: <20261206042516.release-6.12.121@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.12.121
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.121.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.121.xz

Linux kernel version 6.12.121 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.121.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.121.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.121.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.12.121/v6.12.120

