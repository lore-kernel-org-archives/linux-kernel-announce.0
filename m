Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020619;
	b=rctu18Z3UnMsRqtCsN9DXp7Jef5OGN9CgLi+lIA9NEJV1K0IaIb94GJUN8IwM/WxGjBz
	 NkThoHFeA9mrw1bhKJ38EqmF6FG2DtVylIZCJLilc4F97j47ClPxDfOvuGkpu3K9XSRF1
	 V735A0mlWT/r4GqUaGZVIsFrmu0bY5iT6uEAtrDUr4wzVU6qvzD0IPDkjZXvXR/Ez09sE
	 VxsKftXPDyamSNbBb1UsqX+Iiio9W5bbWyh5Kci0nvuN1hYchR2ig1JenKiNCjXaJD3Z1
	 k83Q8JVdJDexexHOKlL73gOdezRHKWODmODe41HPTuNe3lkpiimX6eFGZJrnvovrtyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020619;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=ZhCRo9LW60zorkb7Sq/IcnajjW7yqYW8rRb/Ld05jE4=;
	b=HnljVLWSazfepeoycunhkeBhBjTz9tGtH/Bu+Kfm/arORN9Hd39QlWhLlZjvnecZNuAB
	 MiUXCWvLI0Wo5T6g48Jyo09kqDa4kD21PYKi3uYftUPZfU5kLxaKt4kTqQLzdkgOPBtbc
	 n/W7ydIMF0bgpUjeunXT8XtvGBN4N4uAu+TPRigwGkduf4JfLeMdVlaLdIhEenwDiQehK
	 k1GuyUEZAcmshcKXQ81ZqPwr0vauSE7ioGETdURalVbFo0BLIglxlofgsGhRAY1SNWeUv
	 +y+q+BBpTa4ferPO5NYqoUbmBtmppr4lUHM+0MNsqD9pGB4XCN5V4xRAKJ93oMdQIMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B593606A334
	for <linux-kernel-announce@vger.kernel.org>; Wed, 23 Dec 2026 10:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1798020619;
	bh=ZhCRo9LW60zorkb7Sq/IcnajjW7yqYW8rRb/Ld05jE4=;
	h=Subject:From:To:Date;
	b=WOqG9DCL6fbY9rZH1jjfSmnWGnHO16rnvRWwkB4gp7/hlFhQwFIF+1kF9cSx2+5e9
	 jtPHyHaAk5cAkutujitnSxksCzoRmsuF0rZbSAWxGVLjmie0uPl6YH3bhJI1zafBf3
	 dEpRQYeg4OqUcewUbHLEb8UoLRYDX/iueA7wbi2yKyO2WiE/rmpeCPdppl7dXFsGxe
	 7FZH9uO3SL13/Gn3Buq9UjgfMEiWTTASfX81AmAYo3B2NIvAop//jMeMIjgXXIY/gx
	 YnpGWV0cXC4WW2sre+AAlaJL9njKAC5KqbVraWigW32mKlSql8HRROGXJbyf3vI2pg
	 M1OzwXCDZbnRQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD67A1F000D9
	for <linux-kernel-announce@vger.kernel.org>; Wed, 23 Dec 2026 10:10:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AF70B3808236
	for <linux-kernel-announce@vger.kernel.org>; Wed, 23 Dec 2026 10:10:18 +0000 (UTC)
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
Subject: Linux kernel 7.3.11 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Wed, 23 Dec 2026 10:10:17 +0000
Message-Id: <20261223101017.release-7.3.11@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.3.11
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.11.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.11.xz

Linux kernel version 7.3.11 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.11.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.11.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.11.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v7.3.11/v7.3.10

