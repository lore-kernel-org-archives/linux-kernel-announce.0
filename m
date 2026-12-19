Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685220;
	b=K/2Y6VIKuLxf6pvRlTnzDXCB6hl29zVRMaY+x+68UHCff2BynIKn4m1b9pvAqux6AfAe
	 VGsT5Eu/qsKPI0/5C1U6R44Jfm235087kP9wI/EfAZsjZ4DRHe7qkiT7fPp+8aTelROB2
	 XIL4Hosp7Xq2EqVqwRGug5shqMEcRTajBkBaL8cpOl17KBQAjLhw41xvW+eYy+60Rpbnu
	 9r6nsUAUsA9rW10uynowoOdUsJFyd3toPMaQLQEOmgblB7nwHO9fB4eXfHhSgxtT+oEsR
	 Nh3zrMeLENX98pUh1XtJPhSgyGP5qa1kSk+yJ2vSWibmmwbbbkbZDbGPwC4G3Lby2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685220;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=NGyAAxg/1sJTRu74LGHRB6lYj7YoLfNwLcbNUnSrslY=;
	b=UUY/U29BmFScJLgz1/jIr8JgW1RL6RCyeVvzQ9hUq5etkyPuo0X/S/MwxOTpWtEPZbQH
	 49CbFrKdKw7DXW98WzNp/TFaaLVcHzvI97om3bsFd1uskdl0BPCbbqyM6OM0CirD9StmO
	 P/TvSFryMRGU8e5ZqRcKAYFJURcyu+IYrccL5KENbhk7OBINqkK9ZLRIFT0+VhHYkAjMX
	 +bD7w8iChNVgGEN5UtQtJQWpaL77JMQIrwLVLJTuQE6qwYzJ/03LAJnexyN1nXuJc042h
	 EyG/TGFY/YwfZxjNgCkh2/FRXh5ug1kDVHFAM3KboOp/fCP7jhyKfLVUA7DtIo2jRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB66606A32F
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797685220;
	bh=NGyAAxg/1sJTRu74LGHRB6lYj7YoLfNwLcbNUnSrslY=;
	h=Subject:From:To:Date;
	b=i8OcfNWb44FqawXH6uHdw9m75CNFe5Fc+B8HDGFlxRCG4H0wsp6BQd3bb7HRSFr9o
	 jv/B2RQHOFJCce/E3+Pfkc/rQQSqn5bcD3Ao6Tbrfukc661dcnCo5CddLDDTiRiGtB
	 CCqiZEAfmIxlLnn34qvbhwsZzS77hv8fWyTha5/vTiKnkq7V4IaAbrqoWlZHLcyyFe
	 lfL3cel86bvOvb0QTUOLyoOJbDezHFHNzWi5DQUcNe5u7wVwPGiiwXoROoQSa9Us9o
	 QPfqNAGifewUQFWGNNOoQc5rkqqO7QUUnB7I5dscfy/iQE/5biamHbKXZFOTV/5qAG
	 PmUcGtv3fFV+w==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8A51F000DA
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:00:20 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 35C7939358EC
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:00:20 +0000 (UTC)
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
Subject: Linux kernel 6.18.69 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sat, 19 Dec 2026 13:00:18 +0000
Message-Id: <20261219130018.release-6.18.69@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.18.69
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.69.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.69.xz

Linux kernel version 6.18.69 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.69.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.69.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.69.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.18.69/v6.18.68

