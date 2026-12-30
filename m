Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635919;
	b=d2Aa7WL1ZrfW+aZHyDTKzt+0b9MF2yoXIStRDAgmxbK4Fa7CvoIjkgcKw/VY7k7BFMyT
	 zWJIt9xHb5jMZPdZwyzoS7ueeFmc2GgXnCmEZH7RnPbQsbgLOcoopUjotQnQQVejFqtjM
	 S6B2QNbLPUO8e4TetmOme1cyc1/s1noyhA+j8cRVC366pdbU+/HVwqCvgt2t+K4/dDTMS
	 79ZGyl7cE422mYhADSW+H8eTtIwbUpmFQABfh9XwWX9bm2zkBFKuhC4evpKXXFUAJFlt4
	 8ptbC++3lWBBi8vAK68xyN1eFx1G8Jn6A4gGV7aR6k8e+z4SijHlYLAX8F7ATM4M6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635919;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=tVDrmT+OgjLvNDZ1OM8lUT4msihwUbquD0h0iSgKGXs=;
	b=tQXKUeJl5IgQfWRYH+dgC0lrmYDdt1Lnqldy3MM5xJS1YRrOP7FaT41nlQYLu0D0lAik
	 cTLqh8mPDfx/5DQZJRroqFVKKKIP094+v+i8VK+t+ws0oyu8AEkeOLgM8qco9QTtfpkat
	 PIAIuwdyvtHb+GD36jycP+EVd99+Zff8af1UyrdemZLovsVqPXkRqrnWifICRZ2nRfJZ+
	 pYiR5F48N+cY4OszOZvFslEoeDkGZG3W4mu+Nix+M0zQRvDtuby9KsmSdG1NtWSv8tSA+
	 z2f5+iApnblcdy67UkvMg23UjhCIrJdXM8TYU6ukcWxyrYxpaLEWB44tV18sP80Q2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8485606A685
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1798635918;
	bh=tVDrmT+OgjLvNDZ1OM8lUT4msihwUbquD0h0iSgKGXs=;
	h=Subject:From:To:Date;
	b=fJP8vx3tecPdLLUhPCfhsZXkKB2Tlaz2l3dXehiRY1JV+X4FujnKwbfjuti8IkOAk
	 al0htnSau8bjRm+ne3f2Ij4Fhnc2QnTwwEpkqsuf7xBcclW7K0oz9cHg2LTU5yiAJl
	 e2x/ZRBWU36hnee5Xy3uYTa6dhcJRXvcxBLeJdn7KWL+OMCXLFJXhXCuCj+xOya+R+
	 upz51RpHP2g7MvMLX8vQ8YFAGuEzZQud2Fre63HOzJTN57bDZofTgqb3HjwQqQ0dX7
	 PWtE+xYwMC7R4XW5dPPZUY2uJi5oCi31L36hzyJ+ePq5quZAEs3GKMu5WA2d3aSSZY
	 sD6ntAIcl3+4A==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90BA51F000DC
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:05:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7C375380820F
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:05:18 +0000 (UTC)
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
Subject: Linux kernel 6.1.197 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Wed, 30 Dec 2026 13:05:17 +0000
Message-Id: <20261230130517.release-6.1.197@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.1.197
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.197.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.197.xz

Linux kernel version 6.1.197 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.197.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.197.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.197.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.1.197/v6.1.196

