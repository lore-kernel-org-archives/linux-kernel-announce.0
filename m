Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636219;
	b=pa/5DGY2OJvbZmdPDPc2zVmbbYn5pz3tjAz5g7hSfSaWJnualbwc23pWX43tBA8Z2gVS
	 UYcdyZaWy3srbrTya+5ABMxRq41Y6cVi26PoghIUlgobBFbUTYJT412EmLSX9ny158y7+
	 9bRcILtlsqWoK5VRg/0q7d86yeYIDGEALW0WbJlDJILtZlyYEqXq2DZiaNyJL3J1u1xRs
	 YuuVmUKsjn0sLK5FqlUfbk63hXpL2H5SI//I2YCc4Mem+PZ8YW9t+hr+IZnTinTHpH+ex
	 JG/l6g74udb2orNGWRVjJXeXERx/QqRqa5QBZ8oR1fzL01JT/RvXbql8NoB1XxBlYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636219;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=aHB3wc8HbdHBXuUwsmAaNBESAxneJXQatdEWehOUvEw=;
	b=d79OPMHceMGckuT5TH+wyzvASJbO+LXg8/l5vISfU1tVNtCNAxYH+wV7tCtfjm2J4uzF
	 eSZSi4OfEC8nyiz9Z7EpPBmzexNJlI5vO8ibZElkAzEySLS6WTThXX4oKxmE206OxEAi7
	 rlS8Rs+ogkJF8qeWCk7IOXm0d12QwvvlEQ8HyKz0rg02Liz1R0p++xpair9uy3CirKN+0
	 plwB44UWP5e05ju4bIS5kyKWpPrnD4HsJBIvk0b7X3ODBM2VMDeVUOHPSJehA4peQyzAu
	 VE+6aftT26QOrJLeFdQa7IMo3NSLlS0x9GyYWda8bfKSD58H10xYQcg4fjXw/5YUVqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC51D606A689
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1798636219;
	bh=aHB3wc8HbdHBXuUwsmAaNBESAxneJXQatdEWehOUvEw=;
	h=Subject:From:To:Date;
	b=UWkgEfNMvmNELLuPPDeDrRZL0HYdfE4LxIRL/LodizzhWEmaZoRY0JM6SCvQkjxrP
	 LgeKSjVYI15VGqJGjvO4QPdt41dNWCsfrwCNagZ8+t0z24/ecmKMkOaZwpiA98KPWp
	 /zmO1xtB/nYGIMVvkaW8UK8zfBG2XoCsPODMVPNmNtNXL4tlfdoO7j2zRs7WiP8KvW
	 MqnQAVZXakUDxO+qr5P/1SjTrvCGf6RTUKHOmcjx4cjRycdOrm5Erspt1SoxTPqrqj
	 fNd60VlyHq9jWkUbqXpIaOZV1ZroAlFPhY5jkdSq917Y9Nx5KGYsPKxSOZmUlcEcKM
	 xpVpMMJ8IWJew==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457611F000DA
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:10:19 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CE1E380820F
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:10:19 +0000 (UTC)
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
Subject: Linux kernel 6.6.167 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Wed, 30 Dec 2026 13:10:18 +0000
Message-Id: <20261230131018.release-6.6.167@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.6.167
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.167.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.167.xz

Linux kernel version 6.6.167 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.167.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.167.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.167.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.6.167/v6.6.166

