Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795419938;
	b=QS+QxLJ7YpFW7bmxD0ohdINL/l2uACt1XNOZMOJp2lQp7I+TPAzHtfLu5/0qRtLhqvC7
	 KNnCf9DlZluaZdI9NpGjZYwxdUSzhYGmy+jtFlbozcRNGD780axTOjc2FjOBkdp77/ow0
	 GPqDUEGO3xiyBXrHiQmNPrPSUXptTqOcqnLLsdtn8/BaVu4gC+swzUtljJ1Vv91EVCgnU
	 LgWspJQVftT1XgGgiaR8iQMNXHYIjSr/DD5Y3QwceNEdR/9xPZ33fNmU+mua/SGvBBw22
	 /AoyihqrMIKekNAETIIeUVXrA6HepFtXFkg45izO5/FVHMJog1/aBHgGdHVSOezebnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795419938;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=9CLyN8ANTvXv/vd77lTGKfe/GHdRaJjD7XqyV6OdOgg=;
	b=qRCVG5JClD7eINEAY7tuzC3r89jqWala1bF3+0qv12cYK+3xsZdWBSP61S8dSuHVY2c1
	 ImelZr6wbc8+n1pAkopbDSJscdBuYsGqD6FEWNHebv8DykefNF+F0V8MUy0qPKTsRlWAu
	 eD+zykTrUU7PgsVNL9+RQeP6DVkTn+IcAZxn35Xl+hjgQ48wqGEiMlvkvvCCSy+52tGTP
	 LZ7Az7iHWWhOUrPXzCgJ+9yCAlYTzz7Q4ss7V9qVlf0pxxQ/C/F2sp6yYavouTfxs0VmM
	 oInmnb3Sq8Y9ixEje69Wly5WtNFu1X6XpErKNEy7jY8Fs8bEQ16znHf8EgGXd1oFYDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3142606A31E
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795419938;
	bh=9CLyN8ANTvXv/vd77lTGKfe/GHdRaJjD7XqyV6OdOgg=;
	h=Subject:From:To:Date;
	b=iErK1ECo/0MAovt46D9whmdfBg6RpXrwA0cRK+T0XpfTonA/g758UwV7pr17P1ykS
	 QGMode7bMrlI2Y/fNvGcswsASKoUjfym9s89AM02243izxt2JngyF/7KNBQcR7Up+y
	 56l2mnLId8Gq/LCVpOz+UEXU3mGYyrXfNVDlfNX3jAGozXRhCg3+DWzYbv+NjMVhN4
	 OKgp0J2cUWhD9f3MV193ELC9hbebKcaaSUl+ofEU2phAvNSEAGhKCLpzBPNmgeuL8H
	 cs3Z5tR41M6JYjsOn78Zv7LIHr77o4/nCHQqzSBe3108FkPpkBTNUZCSPa4Q7HtagQ
	 ZAw9afPY571pw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1CC1F000C0
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:45:38 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CAB0392ED5A
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:45:38 +0000 (UTC)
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
Subject: Linux kernel 6.6.163 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 23 Nov 2026 07:45:36 +0000
Message-Id: <20261123074536.release-6.6.163@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.6.163
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.163.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.163.xz

Linux kernel version 6.6.163 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.163.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.163.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.163.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.6.163/v6.6.162

