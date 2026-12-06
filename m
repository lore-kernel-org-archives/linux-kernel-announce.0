Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598241;
	b=uK/8IuEIEl/0dELSiWgLPqRrzrx/XBA404KWrcIaeL5fMHRnuF/gfALS/FXoOSJ/B4LF
	 qUHujksSOyoJS6iHJauGj6lyqPsiLhNGyTDwn7gpgPfSt/b0+9NghCARWZ4q73IZJWLZl
	 T9DM6KrCKWo3ekHOPGKhqHU++fyInqEw1l+qC9X/Qf37iH6dbBgrcwjkMxH11tpufKsFL
	 pPvXRy+4fqsnrwh177WJ3wzGOZnOE8fnhF8wy/biRry+kaiv+E+zatcz2pLuszZR4xCM8
	 8wsfN1uUGaQKkKMZVPt6yV8d97CdiQst8ID/oYBvmVAA+vlRS55I6GEIbhLc48PDEsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598241;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=4U2OK1I4VznZPkxTzBLomHFYBdmey1/jJ6iLiuuX1ec=;
	b=T1N7enVJKRSptnu2ZLMSpM9BImqlYEUqJ+u1zUmRc0JLm4dPGtXyf0BUUDUwtzKo2dwR
	 nPrLKtA0jDn3FB34dFwiyKXmwO1hDRcAUDDdLyGlP0dK208Y/TXB2GSRBR4nTxRPH98Pv
	 /g+jyg3XpFCqAbk/A6qX7tUYwIXnFPaGk4DTn1D8s1dzL8UDwvLiYx75L4J6XpWG9qFbP
	 io3g6IRnyI8pBt9U8C/fiAjQ8Ba/ew9fDuTlvl5QuHCeUo6yIrHfrWL6aSMZ1rBJWmxom
	 O7EYLOwUiPwTvzcEfHztPeuiL7QvhhacIz8FN5sz8lnXnY1AuYUBcfDhee/L0gO+0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E04606A31F
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 23:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796598241;
	bh=4U2OK1I4VznZPkxTzBLomHFYBdmey1/jJ6iLiuuX1ec=;
	h=Subject:From:To:Date;
	b=BYRFlEXoMjuigjrZGJWXXswP5ji0t5u6CAxIUMTVFg70oKF21UxkP/pDO2wQxK8x7
	 AJ+3AP++BMxz7fk1K4hXycmk54s65Ld+AeoWKf2qkOIhv1NL8q0Kr+/zSLtNrSp0KY
	 1ysRGWghXTL9F5NIqnkn5hw4FagFPVPD7tIURqB6Ba6gC5eO1UDnclgllpW6GCgPV1
	 1IxtyfWARNKms3tQm6mi2Z6Cw7xDtgl8Pco1KmQlxGIhvhFA3dvXHgNBKX3GhnOBdY
	 G7d/JCRZ7fPn4/dd5aSJIgK3m2voFG0rdShob1Dpb4RyOLCbQXrJd8b5QEBsSIUp/h
	 YOS5jFyNPQplw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9481F0092B
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 23:04:01 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 20DE13808236
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 23:04:01 +0000 (UTC)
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
Subject: Linux kernel 7.4-rc6 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 06 Dec 2026 23:03:59 +0000
Message-Id: <20261206230359.release-7.4-rc6@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.4-rc6
X-Linux-Kernel-Full-URL: https://git.kernel.org/torvalds/t/linux-7.4-rc6.tar.gz
X-Linux-Kernel-Patch-URL: https://git.kernel.org/torvalds/p/v7.4-rc6/v7.3

Linux kernel version 7.4-rc6 is now available:

Full source:    https://git.kernel.org/torvalds/t/linux-7.4-rc6.tar.gz
Patch:          https://git.kernel.org/torvalds/p/v7.4-rc6/v7.3

You can view the summary of the changes at the following URL:
https://git.kernel.org/torvalds/ds/v7.4-rc6/v7.4-rc5

