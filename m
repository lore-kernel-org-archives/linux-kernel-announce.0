Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795389766;
	b=jp6c2PIGI4/JdHJgeaqPVo36WoLNtr+VbU7IrboaHwYpOCX1Yp5HHMFGKLq6B531uqRL
	 2E7Yq+GV8QNw9A5MQLNmVZvFLMiBKt9qgboQs0xZhfPTsYIsRYcc4rV6KbYvGA3zq1+IY
	 5HcH96l3Rbfljw9kNexXQArOX9PwmIlemJ2Z3/ecsaD4PuCpCpNsNTYGlVUUGJ3215/uf
	 4JK4VyAg4v+UX3UUP/ZMtIU2aSLk43XPzYS/ysjVh2EVxW17rx/JstFavbTXz0ND8FJG2
	 8kH2jPtXG64s+/2aLX5kkQMhvaR4yCOlx30ZDGo3gM34fn2Yxo95K4q8H7ViNLNVyJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795389766;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=mE8acAWBJJYHwQ3TknEOCI3xVRo5U/nidFhhkIIV/6g=;
	b=mZdSOJ4MQOSCVzfvwYFbAhmhXu5FFWR3yJQFuyKrY9cVfBi5FFpm5QaFd+FNqMnQcQ3W
	 xZjLONjNcfCPRQYIgvK2xNjruJnq78sKOdD+hYwNC2hwj6PlQ8OMgrvMUvSj5LvKqv2DZ
	 DUKVlfIdnTdh2Er61mPh7GoUN03Y3QD2h7lWDc2sEKHKgcbBlArnaKaNAgkIVqlRzER0h
	 YKyjMVSsiyqD9B8huRSo4attKuCy11NNuNZ6+2kuj06GtLXO7M93PdsZeT1FoggQ1GofV
	 STFpSWOdTbcM7Lo4XrCfZ9zAV4bHhICosK+pBL9L3Vu612c0kGGKTayJJWjzJ0MMlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457CE606A31A
	for <linux-kernel-announce@vger.kernel.org>; Sun, 22 Nov 2026 23:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795389766;
	bh=mE8acAWBJJYHwQ3TknEOCI3xVRo5U/nidFhhkIIV/6g=;
	h=Subject:From:To:Date;
	b=WOI3EUI0Wa8ROoKJiKMzdmje++hPeoKYVm5TraG4IC82B2y5PaR8ERJbImIFVkZdy
	 aEdovj0e4/a+8Jh+TRthvZvYPyfqjBabYgxCjA2htsDigcLwmZce2RuRzc2nuWYWcH
	 +zTwpx5YxpQ6g0JdoCEpUdXdsyC+5B1QPQgp4CJA7XBZUsFUYrhlWc0KrXfvTtLqcE
	 v6BUOXtHO1HCs9GvC0k6a9+X0VEPwnbUO3VpSeqTirg/ddSrDe3TfkbNfhRdPoO7LN
	 m8gZPcAuf95nk/7gMYPoOMnWu+B4gdLzUGYWhzA/ISYVH1yoForbpIRMpzImVb7iji
	 +9Zn9F68vwEBw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38A41F000C4
	for <linux-kernel-announce@vger.kernel.org>; Sun, 22 Nov 2026 23:22:45 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id BFA76392ED41
	for <linux-kernel-announce@vger.kernel.org>; Sun, 22 Nov 2026 23:22:45 +0000 (UTC)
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
Subject: Linux kernel 7.4-rc4 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 22 Nov 2026 23:22:44 +0000
Message-Id: <20261122232244.release-7.4-rc4@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.4-rc4
X-Linux-Kernel-Full-URL: https://git.kernel.org/torvalds/t/linux-7.4-rc4.tar.gz
X-Linux-Kernel-Patch-URL: https://git.kernel.org/torvalds/p/v7.4-rc4/v7.3

Linux kernel version 7.4-rc4 is now available:

Full source:    https://git.kernel.org/torvalds/t/linux-7.4-rc4.tar.gz
Patch:          https://git.kernel.org/torvalds/p/v7.4-rc4/v7.3

You can view the summary of the changes at the following URL:
https://git.kernel.org/torvalds/ds/v7.4-rc4/v7.4-rc3

