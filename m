Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795418734;
	b=cFtgLemOobYJ2cgEmQeS7oX8SYWrMTpwyefmnhFB9hEdcHQqoZHY/Qnq5Csu1DBzanWM
	 evYnnLGl+aR5TwlZFxNFhkXvGNdYsUX4G43KXh5UbwolQaykUjxIh0pd9ENkLxu7tb2et
	 DhPpxy3z/HXyY21PHRhkt3o2EBcUMmcu+DkhO9pJaBZoY+3y7Akz9OdBS6rjcGYS/sd3/
	 lV5LUSVUeVDoBx3wNtFiSG8wWKC+Q5fKElI+TftFY37UehzwItI5dV7Ms5O5iR9/jC50Z
	 sXlRcPEc58z8gZUvTRk9fAr7SIJl/e557BZWyDiX1XCdb2hvto+mHrDrFcUkeZG3V9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795418734;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=ma4X5/qb3i8uPPO56urgWie2lcfzHe0tdK3RXwVfAk8=;
	b=pTfz2MmHoPypDGBGQw4PLsaanbXaq6/uNNbUGqULFQoaXt5ND6QYtQv+RbDcDmYpQum9
	 XYNct7ZcEwDLkzCt9Cm54Vgdr0mJXGyGrMNnzvVNR1/3zKRTpfwI/XdAqlf95vbjoIRbn
	 Fj6a5sf9kxXn1s1tZcxob+umzAM3k46RFAstxnfRMsJOh0FEg4MXzh5w0b56vopZtK3vz
	 15uiobeCtmdPZcBpEKcvPxlsom5U8kmu/FxfIw3yfLOspWVUB3BIupYtzSDw2GdBHMEj8
	 xCHgeqRRpT1nOiLcEvnlnvO+l/bLXCh7F/jd5oTAVMKhWHDAuaIbRW8yAKTiHZaQhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3F7606A31A
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795418734;
	bh=ma4X5/qb3i8uPPO56urgWie2lcfzHe0tdK3RXwVfAk8=;
	h=Subject:From:To:Date;
	b=GQQ4ojz/T4SAzV73ZTVqdThtxFGojKI9nZlqy0HIv3HFIPAqNxWJ9PhOfJCH2j1sx
	 OdkarlAmM9ZBKCGWKBWOxBIhRZND2O6/ZgH5rts4XOYIPHKQzv0h2i3FWrHndkrC/H
	 uN/dzI53ihUbXsGj/xqlorMYCBj09QB3g9Oe2wwuic+FwGCCDJE0SsTUF7H5xzthEC
	 rjYJvn9Vk8nxG6zvMgDLNh41QkdtIovk4KiKYNwyts9BB0+trsCTrNC55lNOppmISE
	 3NS81zqWkY1G3th8/r6S/ZxXllK6WEaLgTCrR4HXGd9sM7+chuy72pHBNr76RvtqmR
	 GOCJ3rVt1v3OQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AF31F000E0
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:25:33 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C2B392ED57
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:25:33 +0000 (UTC)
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
Subject: Linux kernel 5.15.226 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 23 Nov 2026 07:25:32 +0000
Message-Id: <20261123072532.release-5.15.226@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 5.15.226
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.15.226.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.15.226.xz

Linux kernel version 5.15.226 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.15.226.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.15.226.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.15.226.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v5.15.226/v5.15.225

