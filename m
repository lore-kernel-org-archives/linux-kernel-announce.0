Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040968;
	b=EqIYG1uA34bmZwkxQmVGegukRWKCwjpu6TbGtyahEN36O629NSNFnPaoI76vhZpVqhQM
	 Sn8v7y240hcFouiVla5ykhyPzHyxpHSGOh4VnJ61+skjRnVa7psqpJuxY2CDlMXa9zRaz
	 D40f2iBKPUwlN7HTemgD1ychBGi5+aHMmSCl9Pdt89kRXQs1bn0e2o8aGJW252/Ml1h8k
	 32i2RAs4+nHJ6BnHpq/0ItELURDVVD2bxqC1JaNF4Cu0YnRcOeng+PDeeuKT4H/vVFzfk
	 agzW5324BVlmNZ8Xk8GAS7JMkixmcZnj8SXvKGP3b7tgXbRt0ek0uTOItw+uIrXjVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040968;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=Rung/8kdz3DTA+BUJyEPawEK16y95//1J6NUxuzYNDA=;
	b=sXB8btPdHTaWdN9sLRYOoMj65fhl5xnLSBxOD+uLnyEtoMh27yUBZoY4yM7GbNKpvgof
	 iLx9YTx+XA9xvmzFJD3nIqY7MEByrzWP36NCJPnhvVi1wCjK8wCTEL/ZB08hPjMVr0dGc
	 NFwAZQz4a10AY+SCgUitNyxuJ7UURd44hIF6vKhTv8KjbByyh3ge5M6QLLZjQNzR39gyU
	 r4lFKsdq4UZS0MMIfxI2mJgmkrDbgoTFyiTrPYOloEpez0t3C7uMrFHLUgmCYQE0twjjl
	 nPxoPJLy6Pjsds3shKI026qrJ4DFezDyLnI1RrXp0i0nlInDcizh06p0p0v+jlhvv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358DB606A32F
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796040968;
	bh=Rung/8kdz3DTA+BUJyEPawEK16y95//1J6NUxuzYNDA=;
	h=Subject:From:To:Date;
	b=tjQ4ONjuhZG2sOqDYiPKDQQoKrPKikxaye/NSH5jm4aNl+sqLbDCy9IgE69VY665L
	 fqbaRr1QHABwzYZNB1/ZoSkP0L7IFkZ64Pp3/5rFHpwOTYUYQj79Wz658ENdSuC0LW
	 91JnIj08jKr1GP+8f3lBdf4h1EOLnAbMDoAvYAuIg4I3FLiSPXYWF5DPAzcUZEDC1f
	 kwvBYlcwK69N/RzsB/q0Sa6GHWGkLzdxQBbSAvY3ObgmaADWc/9NE8roZ9MLDp4qj7
	 ZxQECbt6XJCF4kb1HI6N9NWAHuSIBsXbaPUu4o+r/Aan5b/w5YingyG1tLhI6cx41F
	 bUbeEEzQinZcw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D0F1F00897
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:16:07 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71D28392E9EA
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:16:07 +0000 (UTC)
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
Subject: Linux kernel 6.12.120 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 30 Nov 2026 12:16:06 +0000
Message-Id: <20261130121606.release-6.12.120@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.12.120
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.120.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.120.xz

Linux kernel version 6.12.120 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.120.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.120.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.120.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.12.120/v6.12.119

