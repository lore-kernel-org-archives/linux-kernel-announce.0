Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531418;
	b=dmv11em4TVVqmkWjYs6Onoeni9OTXjg0V8i57UfJSM2+fYtiOSNdScAndUsGrwSdQpME
	 zmdtfdk7I8j/wYx1/3rYhLIB36xVgjHDbelIYDMcCgTISyw8mQaL0UfKkTjaPsOtN9kZr
	 pYIeE0Q5t8959iTM3JX99eny0srSx4JYAROjygtA2MYUSGcOyhZqe9zH5iFRXIGL63Dsf
	 EOqIjO8LdYRvc9ASzurVO44R1UbGMktpZL6kCulBuX1sLKzJ5nw962LOnepzNAs5AT35R
	 ZI9gzqWHYMEt5Tp1qrQ82Ft1hC80yoB4adS7bhEgBEPpe67ad1J3COA1TevpXPckOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531418;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=kVnuUZbj7EwT7GY3r2HQ9ZbyiW7aSP/SeZOOegizPJY=;
	b=u2LO46lw03TsnNLJmi1AhEi38mLBQPiXd9ZAXNkY1zV+XFEXAg6RXcm5MslbWlhmeipy
	 1tYI4Ihi7w6YP0BKDVEqhjz/NReqyRO77C5I7ZaOjfMHI1+PhJyLUzj6VMGmw5Xy/Xhwk
	 Z0t0w+98AxuIza+5Bw4DvJ4zsrgxZYkp59mZ1AmJJq9XmvNPA6JprHMyAHDRK4B9T2nwj
	 l9+kmrTxdy8rens+QYLPfI5B1adCHl+M7+g1ltIIIbVVwj5ObxX6I2HyrqILflkFwEr/l
	 epZDxU63J5iwVPcJh72Kj8Rb1E7vgreNxh0j/NmNCAS+6IJ+zDb7wYtVLiWuJUzDB5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B16606A321
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796531418;
	bh=kVnuUZbj7EwT7GY3r2HQ9ZbyiW7aSP/SeZOOegizPJY=;
	h=Subject:From:To:Date;
	b=gHQO+s8mbWoXLQrvqo+qtz+PH1rWvVaggv8ZkeZoihUzX7nxb3vtlx82HtNRYEa18
	 D/fDjKByfnTDePQn+UWEMJVuX28fKmP7TTCNbh9br6P5lfiAMDAG8B8aLI38Qh3uiI
	 W2zhGsw8QtUD/Z4l3vMdV3G/xZwSjl0kc3lOwOnSHX3F5tQHNNrNsE5GE3FFUH6E13
	 CtDeSK7+30TMdJSHmDSf13vi70gLL7fjlswHDcNWev78OJFHbwKFHRbb70BeSfcKXP
	 xIkxBUJEkTj4keydH/3uy603SfYGHbrRG9uRFo9I1128XAiUd7Rruuc7Cutt9WWGcU
	 uiTj7MuCjiREw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB5F1F0092B
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:30:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D093808236
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:30:18 +0000 (UTC)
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
Subject: Linux kernel 6.18.67 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 06 Dec 2026 04:30:17 +0000
Message-Id: <20261206043017.release-6.18.67@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.18.67
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.67.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.67.xz

Linux kernel version 6.18.67 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.67.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.67.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.67.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.18.67/v6.18.66

