Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200859;
	b=eb42UNE6HGeiHV5+7M3kBwwBHS+OtiVZw29JQXlv1CEerBGso34cWD8TKfKdYQPkLC0I
	 2femHCT4q39SWA38ZLICgNQs8zyQkgjjpe2x++G9X7Nc+lcdcTK9kwhPWQjBbKzrhtOwO
	 zGyWcW9sameY783amRJAOtlAjm0v8l67oXytU15NTbQHzlGFmA24HPJ87JU124e1TRKal
	 bFbKw0Oq/YKSIZFWJVuRwKOgt2zFvyf0K1hLF22xuPW/lDrP4WuhD4e5FmcK+JfOIkKLc
	 cAfDZlkBrNqBbqUworV0lvQL2/vGVO4tComl2zVavX9SpybBPA5nUxOMWUkmG6ApQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200859;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=cBezXWwI5OeDESF62La78bxRKEdb+gQaCtGqA9nHCTY=;
	b=0hmvKuxxAzKpgfDcekOG6JVH9VNW+ErQHeET+JGyFRXHW8mg4dev0lcEfY5Jace1YIeP
	 5qdu1vmOs01GmgATwt+V4EmViAOP7azMqBN0stbkDm304dRQTwzthjxRnlYDrQn4igH19
	 kOqoGqF7pfft81iG9Y8SjYX4OKCcHVC5d49tD5DdJkOLaHl7bOVyViTz8pRgKUJfsgBKr
	 AaLwHLW3FS8+m+h9zC2S5tw9/NSH1UaK1f944IgES2miFrc9lpsUDIme0+q5tZ4Zgg31+
	 QdAI9XvAAozSSyJmQdVYnge7xquaqDkF/2nBd2V4UaI9WPR8esLKvwCNq7bQUtIyx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072F5606A31D
	for <linux-kernel-announce@vger.kernel.org>; Sun, 13 Dec 2026 22:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797200859;
	bh=cBezXWwI5OeDESF62La78bxRKEdb+gQaCtGqA9nHCTY=;
	h=Subject:From:To:Date;
	b=pT8v4VzSyOwTrcbXSQBkciFTmNJRkaGFbEXAwKNA5QoYdCxt6+A6C7Ldf+qoq7TZ3
	 TPHFWAAdJb004K6+0od33apCehd89S2hS9MEUUgaRBgUcnsZ5tFDecNhYp3L0WvBEz
	 +RSg0UpLY23n4S2cdia8U4O49IRh5tJ0QsyAJgfjW71A2uFjkjMGYCaLKTSSzrLcuB
	 Kv2TLcO1TZ8zUqyn6xLW5EegWNWu38NIHmWpZ3nM7GYTbHeSwyN5w4OC7G0cQ0S+rK
	 qDw18bmfCpDOMge2ze2E8wsTuDuKJGpXqTlRZ0adSR6sezxTUax7uZ00J2251cI+Nw
	 TbeELcJNhMU7A==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827AD1F00936
	for <linux-kernel-announce@vger.kernel.org>; Sun, 13 Dec 2026 22:27:38 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5C2533808236
	for <linux-kernel-announce@vger.kernel.org>; Sun, 13 Dec 2026 22:27:38 +0000 (UTC)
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
Subject: Linux kernel 7.4-rc7 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 13 Dec 2026 22:27:36 +0000
Message-Id: <20261213222736.release-7.4-rc7@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.4-rc7
X-Linux-Kernel-Full-URL: https://git.kernel.org/torvalds/t/linux-7.4-rc7.tar.gz
X-Linux-Kernel-Patch-URL: https://git.kernel.org/torvalds/p/v7.4-rc7/v7.3

Linux kernel version 7.4-rc7 is now available:

Full source:    https://git.kernel.org/torvalds/t/linux-7.4-rc7.tar.gz
Patch:          https://git.kernel.org/torvalds/p/v7.4-rc7/v7.3

You can view the summary of the changes at the following URL:
https://git.kernel.org/torvalds/ds/v7.4-rc7/v7.4-rc6

