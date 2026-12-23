Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020020;
	b=W0Df2NDRQw7hss1X3wm03X4MrLjIjGxGjWtDHmxXf9jxpVltY6Mzh8fdarLxkVSf68S7
	 4AlxH8liFZxW/eNYvLpk/n5uv5L3PqIABnIep1bNaNn4Iz4mZB/CDKBObP2V0zD4ydCoc
	 F/3HxB3sljcg5SXpGLkjvrzHu1nPdtkdxbza311QgRTb5ERpRyigqPZ3tCFwh9mdTRaqX
	 TwCF3lgCOxpKT8MXm+p9dtTFYHV9MZpcmMjzW/TZSaqOtNwoJiiB95Toxy0bTlrvLoJGH
	 JgIotYJK6wiFgFUp5LQsmmlgOYPpScqio64xn4ta1ekowCmpMFZnWmmTYPW9XyYUZ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020020;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=L3T9UOks6VMIgMQ5LBatRtSG6aOyMU0lfQZTyujIlh4=;
	b=HEoHIIpMQahECjLbpaGFHRA0blJ/eM7iucC5VFvgKL8rtt4rEgqO3vNhEnIXPSpLgtm/
	 609bMf5uCoV4C77UiyKL0pr7Bpkr0NdJLykGOTJYE6LCCdtlRcqnD0Ox94Uo3ZIASiPpH
	 feoXUYi6CrNAMb6l4wKB5qeW9Ur0NgzFrkguruSPxw7NspQ334s0UZP2pKZPI8L1xtm/6
	 GvtXH9U/kLKujgGyBUmGZvyw5+OFcDxRiWPvz5Q2dtrSrj160U5SjSeJ3zV0p9VVRVIBH
	 puBmDvMdsiteUvR8K+V0JzmywB6SyuLDb76ZUfaRebiFJwajmi/QLsajS1qJ8wlibPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D85606A338
	for <linux-kernel-announce@vger.kernel.org>; Wed, 23 Dec 2026 10:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1798020020;
	bh=L3T9UOks6VMIgMQ5LBatRtSG6aOyMU0lfQZTyujIlh4=;
	h=Subject:From:To:Date;
	b=c6Hy9cKSrO/9cXGzT+eC1Y47p9UPYomeApsaau3dk/cI16o1V6xd0iBrVWksQ+T/u
	 WJ3JltaT5ZeTa5C7yBD6QGyS8Plcu1qNWbeUf9yGClhI3mnUnTtoFs3GL78j+MRDDx
	 g6VUFgjU574x9agRiqqtXGqfO+U4XfU7nsEYK7YlQ71+VDB9mnID4dFGexOjauZgTz
	 fU5Tr7IR9R6wVwCM6cHkhewK7G15Lj1fClf6wKxgIK+O9S/V5lBwcGFMvjsNDaHgpQ
	 syDvucwLR1A5j0geQpajpkWyTAXK1IiIZqiMhR1s3ff4qk4rzyzbCLhQkRMSwI980L
	 sck8bWcyD7wLQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D80F1F000D9
	for <linux-kernel-announce@vger.kernel.org>; Wed, 23 Dec 2026 10:00:20 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EC50C3808236
	for <linux-kernel-announce@vger.kernel.org>; Wed, 23 Dec 2026 10:00:19 +0000 (UTC)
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
Subject: Linux kernel 6.18.71 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Wed, 23 Dec 2026 10:00:18 +0000
Message-Id: <20261223100018.release-6.18.71@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.18.71
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.71.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.71.xz

Linux kernel version 6.18.71 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.71.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.71.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.71.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.18.71/v6.18.70

