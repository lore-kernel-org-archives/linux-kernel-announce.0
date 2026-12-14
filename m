Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261921;
	b=G6OyE3cP6CxJATAGqa67UTOec5eIOW0WnBYTtVTJYlH5cAvr1IOSva0751ouGF5/2WpD
	 yzUBYIC/2RE3fi7Z6ek1NeyMt+2Fwb34Uq/NmSDvHllAsv3gkP2LpV9xgloLMJut8sHWd
	 YajaGApzXczO4Hmk0Fjsxop7ajKePscHmf2Yu+60XmDXRU6JTOxPRMCGojpGnJoU+4sLv
	 ajsPVHN6utzhRW+gNFoGr5kxHjT758ekvWNesggVx6pPMA7LXfqJUle1Cncj14L2TA6Qj
	 IqTAu1Ri6idUYpTahTldZQiSvxq2oEH+A1aYPVBNdQiyqyVl5GtzAjie5XbL2L+xYbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261921;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=7GaBE3HGJ/279/XIrnxtMKwY1vWIq91Vs1JqqWsAgW0=;
	b=Qn7D17zHS++AgtvWVQNx6oFF6NUADO2eUD6Lv5uqyg6g1B3KoB1nJPexUa6FX+QREI4n
	 w3viimIamkSoAEVgshNQT4GVtD9728h6cIOpRtgN46vVv0A8Z8Ppf0qzg9nOEZHwJdHhI
	 f1ulJZKFnaTaV2/pvK//dwXT4g3MX94fIwGZr3N1DVutz0U6XIB3mUakOpF1vasM0eYvZ
	 NeI4DZw28Ugzq+O5IB4E41mLA6lSEZShSyLFD9YBc+1eBG7YFN661QrjocMTQVU+LkB37
	 FQkeH8kjkkJ0EjYiOPkorug7Sp0mXQOYLq0dwROLrp7Yxqj6IdFpLNYl8tlf3HBOW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B711A606A32C
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797261921;
	bh=7GaBE3HGJ/279/XIrnxtMKwY1vWIq91Vs1JqqWsAgW0=;
	h=Subject:From:To:Date;
	b=EWV+M2oNnPRlm2NuUHijj34j5N73jmA2E7BwQKiTrvw+ozze8ndCNE/ZNimODeoyA
	 zJhpaobSnrgQhi5QDX4CfpWoRKET8kfB2dQh1CK9RRTewVNYNICG25chnUk6wZxpMj
	 pXWZA6rPolflnpZnpyUf1d1sAHR48uz1WS30+nvvpJZseA2oxHsYq/Kc/sVhl6fjRA
	 y5Ecty9Y3nigH0sbIcd5ndBseXZ3hLppGhaQ5TOkpuZDbyFjoxdnXsPEJM2uc/e72t
	 aXyLJBGK6XeFLF/wJyF06M4iuLWbbqS4EdVsak/ASgztphGZuqvh/Kp3SxVlEcrCHE
	 +GCWmJEJe5OtQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611241F01563
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:21 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599793808236
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:21 +0000 (UTC)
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
Subject: Linux kernel 6.12.122 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 14 Dec 2026 15:25:19 +0000
Message-Id: <20261214152519.release-6.12.122@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.12.122
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.122.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.122.xz

Linux kernel version 6.12.122 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.122.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.122.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.122.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.12.122/v6.12.121

