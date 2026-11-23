Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795420230;
	b=lOtSYBqtDUDhyNK6OGINlgugJQqlAS4PQSMESDuBsrdmEKLzryVdaSGJvcjl5fnaKaWb
	 Vr9v/2kixxgPVAd8ziz55Iv3qhfUHzNCyHYnpaEvd0hxlSZdPSEUw2BIvF1dtjtcXHuXg
	 A1RJClNOk270wklh+B9e97hBzk1MFMWjAVWq5uvcB0ao3OgqdM6NIHr7ByWfjVad9EVCX
	 qQYExV2YmxObHihiWzVWr8XBNeJzF6bvBCtBcZkZMwwETbN0laTStkwelFP+50zbOS4u9
	 tMjaICXvD9aanhOoW9+mFxBUU+jJcVP5lvAj91t32dOjlnumCefli4v05U0QKfLlAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795420230;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=OgFcLDNPAD/M70oDi/EJDS/bRtrRmWc7NDk++FAko+o=;
	b=lsp1rnj8gGJXg7sgF+5x6Jq7qsdyPTd20C+dGmEmHKH5i8GNpCmq9ULZXe09lu1bKIqF
	 j6Ok9bOKV1i3Uj0m7V3rKiK1hpamdfFZWWUJiExcJfw8ENxfXrhwzBAFEceb4y7w27kZ4
	 5u5U12o22cxy7esiUmha2E6b98kLWo2NhZNobKnhiurSe7FvduD35o4qWm2YOShE/K3IG
	 sRCJahx1Ym8ZrBE+587Ha+G1KtjLZKUndrJ/8SF/+uN5acDCiimLmEzpGtHi33pBwM+Q5
	 hzkch1ysJShD/ejAtrtm8Fv0U32gL5rUmTxzaBtQvPZy+PnDO4ucPWor/9Ua5tPDJEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEABC606A31A
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795420230;
	bh=OgFcLDNPAD/M70oDi/EJDS/bRtrRmWc7NDk++FAko+o=;
	h=Subject:From:To:Date;
	b=e4HFmKTyPJtljojKpDr++A/ZeqoobvvQAQffsHJq1yA7FDiqewJSiuY1Za+GKYtgw
	 Bebcfv1IIuZSvIMO8ipm54HjNcWek2W7zRAS40VVUZmViJvNJ3SxtBnEwmytum4RMX
	 3MgdFahBL79dpBGUSAviWVCX5qRfdw/wu2075HvT9oBQFI1a1A3y0Y4UzhNaQx9kC3
	 VF0cdAemvKUBIND5yCmPxpIhjqq2gIRf3pghFHjdsDT3s79kXuo24xty1n11OzSuPv
	 bdimyDyaJww7C9OWgiHJRQY6J76xK+mPU4p7YjWLMeTpVGKydVSf0v6ryowtSfYiDe
	 +quqC+CypOarw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C55C1F000C4
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:50:30 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CB6392ED5A
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:50:29 +0000 (UTC)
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
Subject: Linux kernel 6.12.119 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 23 Nov 2026 07:50:28 +0000
Message-Id: <20261123075028.release-6.12.119@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.12.119
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.119.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.119.xz

Linux kernel version 6.12.119 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.119.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.119.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.119.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.12.119/v6.12.118

