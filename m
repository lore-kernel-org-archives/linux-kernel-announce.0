Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108142;
	b=t8qqx/ht6JN1FknScIJt06sA0pCmzfL3ms6z8Ujjm8jLh+I9oIygQcidQ0u5NAL12pv+
	 hrKclkmoaLADbYW3xbT0gwrGelq3ITWGp6zZkiJM/mHaQMG+e7kQce3SuqGLi9sODKK0R
	 DzyLydIFUhTbFdkqPiJOAv4BLfHw9uFDqouoNkGoV3zVOLwr+NKfT+VLBdcVVNVDBPG1A
	 HvpnG8S9gkEhCRBbQPM+tzX0AuY/h0h49A5d52O5olz1/l3aIcCZ3fElgjnrIU3kTZev+
	 k33jkmopOCphfNPRj68WqN650DwRD4X3vBrL1huplmjN1HH3LA+/xdRG/7+ulBvf6HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108142;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=5IlI++uGIO8p8maXyXEeJOu7Qpf6fR6zaLqOL974AXg=;
	b=iMDHRaNnkjnKtd78ky1VWzO2fkwWFwuSP/H++nV7waS5g2YZDgIjPXFa4/62L8G+Njfk
	 nMYWQZY6/mRAhZPpZGbb5XR0yox299y/tU/CVcBR+ySARqAZgbWtZlGlgo4d74HfSUVxr
	 oCTfNNDiHbkWmXtZv9j1UK+lH/nQLJjZhJibDrkAJcgzNbbjN7NiBZCyvERKqzqxt1NJG
	 soeWJZSFB38wcfuF62iSXGhrpqHR1Q4i5nLvdeLbX1BndXCilArvPTrEf/MnYJH8taynu
	 WhGiVA85c6Az3HORjfnBu+akJ/zXqzSvRgY1DCFhy1IsdHsf6FlKBB/qrEnvUKZP61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EAB606A337
	for <linux-kernel-announce@vger.kernel.org>; Tue,  1 Dec 2026 06:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796108142;
	bh=5IlI++uGIO8p8maXyXEeJOu7Qpf6fR6zaLqOL974AXg=;
	h=Subject:From:To:Date;
	b=iEL8Zlm2c3Vd9o6rhzDY18DFleuFqajr6khGtAtu7bJpowXnEbcrM78qIlHJEQ5nC
	 WgEfeujdluCCrQK+s43/YXSNk3tx/og4QQGLF5riTkREE6W9d8iB7KMSANgzzXrbky
	 4rrITOPelEoGFqmiZx6WQjIg6vJZT0Ty4W7vF2+QbftFIkO+Cr09mKSCRj39iVdlfv
	 zxKI/KzXjETPC+UTLiq4Ojt3kmEGDJU6RI1NDJZs/HbnruV91dwGJ8YgPG7e3xAkxl
	 LGn7vXh6pwVJ2NE3v5X4XFgQNcgZKBgobNgYJ8sioC8CqhqWhUQVctX44/60LayAib
	 5UYTCrxChWNIw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69B01F00893
	for <linux-kernel-announce@vger.kernel.org>; Tue,  1 Dec 2026 06:55:42 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA5A38068C0
	for <linux-kernel-announce@vger.kernel.org>; Tue,  1 Dec 2026 06:55:42 +0000 (UTC)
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
Subject: Linux kernel 5.10.276 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Tue, 01 Dec 2026 06:55:41 +0000
Message-Id: <20261201065541.release-5.10.276@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 5.10.276
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.10.276.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.10.276.xz

Linux kernel version 5.10.276 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.10.276.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.10.276.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.10.276.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v5.10.276/v5.10.275

