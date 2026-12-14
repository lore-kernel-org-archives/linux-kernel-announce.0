Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261925;
	b=1qM1RtBuZu6UUdZG/ltneY+kBw9z1YGI63tp0FiuuJ4nw8vf8EdgnSK2OeCNmkvLnBO5
	 qYE2pvWOhFL60GQK2VKaZhRxQNQMmbAO2UPJnZvDlsc0okd0tP56ylOmsXJAefrd0ZfZl
	 GcGzLg/EkmzUpOfiOooM0+ciViavYFZIDjv1LsuLruadWP4MhkyG/O5atfHHQ1UFugV4/
	 8mCi/gccnMx9cacgVjDNTIQdVvEKa7X9c0j9j8nwpmGjgUDNVD0fd47ap0+rw7NzV6sft
	 YAMSzY9Fd6u3A88XTd+pKLzKWdGTUFqQLnGnLaJe3KgpGT1muWJEBPnaQtHRbDYVePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261925;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=IY7tCoFan+1oQ9OlxssdLHeiSW9kb1pnCRMpk7n1sHo=;
	b=1uSaU+5kcXd+48du41iubG7xWlGD5g5ey51SgpJKSa0fcRe7aQGD9BZqwAWvW600W3xO
	 oPhmSSGAmorB5NeTHxQOoyP9YjmIMiz8rZhQ+NN0Gil0LgwubYwdC8gYT0ZEXYsMu8aPt
	 tSnP0N1oce63D985gFHE6DG9ug7q2YIVq0ojA8cm94/jdUmk+/WupaJ8FpDfhJyqSgCHb
	 N21DUUU7rO5Jq1Gcm0LWyAP+8VZO7kKKMG2beo/oSyW3qOAW63qOt8KRY/ZJJr2Kwexiq
	 M/9dNDq59dYCs4p06cJiNxJ0WzDkB0d0YBTEZJBNwPCXDyGN9PJfLoCuKyuh/xcMfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BF8606A329
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797261925;
	bh=IY7tCoFan+1oQ9OlxssdLHeiSW9kb1pnCRMpk7n1sHo=;
	h=Subject:From:To:Date;
	b=PNvQtyLQ3XrKmVDINWa2WvY4nOBm8ExefINaCILRVWTNiX7nSO+Te8WRDaBu9Yrxr
	 meZjtaZUW4woRscuzOefc6PicbdW3CWc+ECF+M+6Rww2pRagmjoXOZkngUHfIehKMr
	 5E/cuCiWqwql7EF6EMZNv8Np5i8ahzuCXOxX3kd2Pm1LoNYGJyQphDIlI50zd0J2pl
	 h0/Uq9vJpMiZcUSoSKZ4Lpdhgmaf/ZFPMzD++qgEKt5X6HdknShyGjD9TTd8/inRJA
	 G2cUTYk6guNvuaoF3tFSgdWYxhNAyKyx7DvvE4CgE4jgpkU45xm5Pndmzw2WL9wJwQ
	 KdyGIZocux6pw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655D31F00936
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:24 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599BE3808236
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:24 +0000 (UTC)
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
Subject: Linux kernel 6.1.195 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 14 Dec 2026 15:25:22 +0000
Message-Id: <20261214152522.release-6.1.195@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.1.195
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.195.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.195.xz

Linux kernel version 6.1.195 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.195.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.195.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.195.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.1.195/v6.1.194

