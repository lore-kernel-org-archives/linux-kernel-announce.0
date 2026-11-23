Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795421149;
	b=VMEWHZaIXhNgRhvqXPXkqqm1UgWxmn902SgZeQmNb73VtQrUaqeMp7KfSAOG0F4kIdqv
	 6JDME8MWIqwSPXc7m0w+zaduRtpPIWJ0Mou16CamKe9Ql4zeWNgntWe47If6Z4YoCvdGm
	 CooUEzPxEKx+5qZDePsJc11mYPUk3Uw0V19cxCPbzxj9V8cKKxYrpnRs0zJhpmH7r/UdG
	 kzVbH1fbZqlrZMzN3ofn0aqu5AT5OWGyzrSadGpsSa47mGeD2kN0GtDEQt9/a82G7UWfM
	 g7ZDTihs16wX9RWnuWJCp1hFpwD34rJELnz8arIZ5locVRBL2We5vhJWKLuaFFIwNyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795421149;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=pXFNh1rjC+adrRIZCfGti/Wplnjxge/e7144OCqcaYs=;
	b=twYEeanPAUsj8ukVnvDn4x+b8PVNLPsPS7DLBGapFHzC2Tnamm7IqJGykL7Z2jlMlhDP
	 lfDjazj/uSj5FkBWfhsFBnOtEWeqOgaN+rAtqQYRsr8hMVZkqr7wMOHhnRGvqP7gwYDOk
	 wVVl9JerZjec8UlpNTL2ANme/ZM8ieRedArgHO3NlvPiEuhaA+1N3nZypO9+FjbwgSY2F
	 cecm6AFbO3h85EASQ/LjEKIdWRSc6icks9zZLHIMF5DQYwRI0pyC0C8KGq94hN0MVY4G+
	 LlwOGIY9X5PGNlmA+aBwpEzf5kpkcafg3OyIOXLRFuj0C1cTk6pKmcYOOVHbBo8m7pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4724B606DB5A
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 08:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795421149;
	bh=pXFNh1rjC+adrRIZCfGti/Wplnjxge/e7144OCqcaYs=;
	h=Subject:From:To:Date;
	b=nsmU/DMkDFvNb6qQyLP1czmFoaWCOLv8sV65CKeLbHa4DTrqN7uwWqmB3iQ3W5Wer
	 WhYNwMXZapprVRmKaElfnQzqJr7kv48T2eCmUfC/ltgQLR6xG/5f4R4bm2FI3SjH17
	 QIThVe2BdnMno/RY4FIS8qLMpQAuWBWHMJ2zsrELx13DC5ABcfo/+9mK114F1GvYkq
	 p46y2Rhvu7brErCRllbX5drXt8wp8Paqn45vOhZkdvWmQsdSgCGHUdU1/oNtA6QDjL
	 yQYoFTOAWomlpMxX+dNmSSI0LPTZgRifHI0/A8HNaAvQDqVLFwCpFLvFjUXUrYrLiX
	 TSm/15macgINg==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB901F000C4
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 08:05:49 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CBD392ED59
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 08:05:48 +0000 (UTC)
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
Subject: Linux kernel 7.3.6 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 23 Nov 2026 08:05:47 +0000
Message-Id: <20261123080547.release-7.3.6@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.3.6
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.6.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.6.xz

Linux kernel version 7.3.6 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.6.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.6.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.6.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v7.3.6/v7.3.5

