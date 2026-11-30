Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040967;
	b=ZtOAk9uCeyYAbFhStObO7yIq3dAIraMacDsVv8fTjbed+WWeltigXI4mc5WhIkfnMSYA
	 0HttbaerzEsTcezwID3ug/0Z+FL3oso5/nhWnJpQ8MuRDDF/6FRkBVpLD7dldhiQmW8CM
	 HWXgN1vR7qy1sScZyqLLpOTaWwrDWyloR5qhuf3j47tVnC4RZcQnVP/sQHnt+scm+mn/0
	 RdefvpYnhEL22hHQVZ4BsrlnzJdUKP9qSbKwxGSx1/oQW3Nj5Q2VQ9u7jCxmnAHJZ35JT
	 RKGQq2+ivThbfYHjeFogB70Th3fzUlIetcgDk4qkz1swhMz+XA5TiScP+YJZKrN8F2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040967;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=yc2MwJbSoIivoH9am5a8DJ5Sg/7vSB6/z9PhqRJs/5Y=;
	b=3O1fW2WBqEDosRi9Zw5t96Li9sBTXaqEGO/RbVeHeJiPNjQYFRrO8fPfPRWdOBOytdKg
	 EyEiLXDz7OM0OD9zq287N8p2IrhiFw7KMytb3tIoWh8WhmcbULcLcYttKAKSoV7wNpSHO
	 OSv9TUkm5jvQb+8r2RGV7f77zBK0SvzjU1sRA/+/vs8389wQ45qlaKhHyztpmCqdbMt7w
	 s41iWqOSsy2ze29VDTtb19GvIDcjxUW2zoUFxS7WMUnry8AmG65aq/hJXNj0QXk11vWPO
	 bE5s5uBkCn84c7nW8y5zzfot6Du/EvDQKF2zlqXlvu2Xg41+BBbtAIyRhfAXNw2fRxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24215606A31C
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796040967;
	bh=yc2MwJbSoIivoH9am5a8DJ5Sg/7vSB6/z9PhqRJs/5Y=;
	h=Subject:From:To:Date;
	b=dYEz0XvIuWK6diwxCdgCjYeWGdwZZ/CSlg089dU44Ix93jsfRKEuzD9asIhiIsWVh
	 hILq5r/aC+xA2WWqCocuUw9yzctgCXvq9Dk64nsyfU0KvdoTe5IB44dFjTI6y72RkT
	 DvkdVro5Yk5uxIbH/rGxQe2WV+h7kz7PF1T0ZoCQxNUsIOs8yhSmeS+0k42WtsGNIp
	 o/J88sT8pRfH3qKS6RmHnOluAQ4zV3CLRvgIZDkKEzNvo2qFvpWFIavi4u1qHfW1au
	 ayKZXrRDB5d1xys2xBaSQZ8W06pIkXGPtC2SeC/dHKd40vPbomVPLcBq+qaiH0iG8Z
	 375cQ4/dFEwnQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594971F00897
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:16:06 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 371F8392E9EA
	for <linux-kernel-announce@vger.kernel.org>; Mon, 30 Nov 2026 12:16:06 +0000 (UTC)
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
Subject: Linux kernel 6.18.66 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 30 Nov 2026 12:16:04 +0000
Message-Id: <20261130121604.release-6.18.66@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.18.66
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.66.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.66.xz

Linux kernel version 6.18.66 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.66.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.66.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.66.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.18.66/v6.18.65

