Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531119;
	b=W5GL+Y6aD4VWROLpKeif5jTPryuxtfSxX8XUZN2yybZuetLpKXUobHHyL835XAuEUu/F
	 r2c4U0lix44PiScfamLvJERcufyIpxKHUJqdDHhMU82r/OvW/4zeWbfKvudJJhXjoiXQa
	 ScTERmNPktC3L/p14W0WSyJyeuv5AnnPDUHh/ZGY4thRFSfvfl1meFUurVAQBA53HlBL2
	 sjuQjH05EFNva2nW9MvGb6s4k19ryxqPdjnYcBk0cCmImKyxyi2Nkabx3B+QehCWnl+hN
	 NGlej6mJ+wuwd5KQEpK7JBzSCJwAGA59k+l1agXg7tnoF64CUQIBwPaMniH9vYlQyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531119;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=96EgDqp4twvnRb2LACYivFeZWDXhVP1sE2G+HvImcUI=;
	b=en+qkpPntPHyhKX3LTsTmvLe7ELF4ijUEgFUoGZl5qK1w1/ENcx+s2dv2NVqNxF8lUoN
	 VHoXP1Hyvdm8C8i8TT0UyqIkkjQhdlrF4V7kQ7ufT+9hrX6sEQVxYGzlHgg9jm8JqYTA2
	 8qRcRIdoFJXaCJSZBHtOj+L5gWul6lvqdqh8yQAOJdE0LsLI93PXHDu0u1j5umsxjBi/7
	 V2ZnQYEbd3Ru2jzZR0ayweuuQ2yQoFLOliyhyYqg9nxt07NkM2eF4Q5UK/vod6SJhL/7z
	 zXjpQNFKeXcLF4oRyvRuyVJDNHvjwJGfm20IzoQh9RQK8/n1S1wrfS3AafjqPgX5vsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402CE606A335
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796531119;
	bh=96EgDqp4twvnRb2LACYivFeZWDXhVP1sE2G+HvImcUI=;
	h=Subject:From:To:Date;
	b=MUNV6pAgZxB2Z0L+8TAQTfHSkfLaPGVS75nB8BQVu4EiP4vkI5C+2uoDe5G2x6RsY
	 wKUCGFiWX41UrkerK5IIHzntcaN6C5A/SA2KKDo9IVcl4hUoiFRqFLnvf2QuV5WD/N
	 f1H+KgItiZ4cpJMsqdTFNS+w1OwBeiNC/5NEKUErodz6JrVsBEnYWRtVLUEb+RdWmL
	 nl+e7Qaf6yJRf7ygWI/qLdvZpnjMob85PfokQVUHe5QP14FXtZDsjw1bLccG6oC/OD
	 fAK7Jd3jAOlWDm7ZNwAk8+VDmE7RN+DWr/dIvmUcpGE2r6xmrD8UQkJKIrytDKnDA4
	 mSxIGXQcor7ZQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273C41F0093B
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:19 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C87C3808236
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:19 +0000 (UTC)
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
Subject: Linux kernel 6.6.164 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 06 Dec 2026 04:25:17 +0000
Message-Id: <20261206042517.release-6.6.164@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.6.164
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.164.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.164.xz

Linux kernel version 6.6.164 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.164.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.164.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.164.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.6.164/v6.6.163

