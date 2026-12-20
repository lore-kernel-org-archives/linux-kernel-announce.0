Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784818;
	b=RI/kz0EAD58isJXjqGR0+4pTIXejbxkN/dM4LDvxN0gGiwp12SkFcvYitrHRPb03iluO
	 ourbJ8Bc9KBRcr6xHp+5eNNM+i+jmVf/kNGHOfvPxcoTVvr7NvAYStijFPi/lr0zKHj2B
	 WLITWW2Q6sVxE/i/Q0QFm2UWZevLmkMi9tGHgBwtIIhf2qMuXRHqw1tCg9lfEKskKwbv4
	 ZoE1mZDzBK1XHkiq18no6h/ZNo6Yu9lt/qe2/DyaPIWpIv4KhrUiIIu0ff4ToJlJqlElz
	 c26jk2EgBSR0zkik7j/5Wcssn4wgvRyKmr1xjUSR2eSfGAp4bISJrNcV3OpD7An34Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784818;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=G+pLH6Uok30K0uNZqdt7YHYSuDfJRh6mWgPZ73e6ZZ4=;
	b=fkOKzzNewt+y5k4VjtyuhmPZIdQ/n461jXom3juqjzZbZtSp0WIS/Y4jl+4ZJuy3GuiG
	 7rVNLzGtcA0j4HjdhWMFDLugkIpc+FY6BNjVRAPCFciM/d9wDi6Vxq562Esu20vTa2rw9
	 hBrPRi0rV7kj1WdI1eGsh0zfuXVUq0gabw69OorijVXiAxbYnqqhi5BpX0ZswvZPCg+zz
	 83uReFfq6c0pQhPHRW39xu5OAgLqqgCmDd6ykfsXbkTElLExyY6VGBBDU/5LW9yR2krcX
	 V7NrQKrIthXr//PUP93n37Q82cg1JovUJyKJ/4bB27ejIhLV1rGo+fzrmCBcZNgtD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A49606A31A
	for <linux-kernel-announce@vger.kernel.org>; Sun, 20 Dec 2026 16:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797784818;
	bh=G+pLH6Uok30K0uNZqdt7YHYSuDfJRh6mWgPZ73e6ZZ4=;
	h=Subject:From:To:Date;
	b=Tr2omIdatCkg6i/zpt/RBHyUFa5SzZLG+uFYL8VFyfEosAFedPMbTZJqtYGs6BcsN
	 whZ0s9B9rPQ7TQwEJ6lVvIHbIsgxdsqQtyjSAUXwhnLaEGIkvBHsFEqfLoiL3n9ei5
	 xJgzb6MbZNfEMN19Z3HAudMm9IbgngeuEp1Mm/XiOxxNNMVIp0049ooq6SsTBJWhs/
	 8Gm+5rwbuQW0pF752ZMdeuUna3hUvxFzF6ip4iDHcu7mcb6JiCdKQ9rO8wxe9CzDTF
	 xGh6aVW/SUrzFeC4GArBFY6m8DT1a8T73WGen+XOMC5VKfSRJbxKNuJgfxE8Y7veFD
	 GHFFZBiFi99Tw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CBEA1F000DA
	for <linux-kernel-announce@vger.kernel.org>; Sun, 20 Dec 2026 16:40:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 356C03AA9433
	for <linux-kernel-announce@vger.kernel.org>; Sun, 20 Dec 2026 16:40:18 +0000 (UTC)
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
Subject: Linux kernel 6.18.70 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 20 Dec 2026 16:40:16 +0000
Message-Id: <20261220164016.release-6.18.70@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.18.70
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.70.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.70.xz

Linux kernel version 6.18.70 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.70.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.70.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.70.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.18.70/v6.18.69

