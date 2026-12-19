Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685221;
	b=RVNi6dI8mC4OEGwAwOb3o3a0dzs55UoE+AsRgFGs1THc0UhkC5rhjUa6vOQiBsWjslyO
	 PxigkMHZ+nuNmaRGWywNvOGXcwk/6wPSECQ8MZzK8WkrUixoNmwc+i3dY/1Z5ycQiHCvE
	 U1Auojv7pgz47y0xFFL6wcyMMcMxJUeqC3lQqY6KALru8Qcve7HlH05vW0fbSB31+Bn6I
	 1oP1OeVES0W+3//4OCdhQpkOcKqy1dJj6fwIHqjT8A8z5OPXIFgIDJTPFPvHdzyGgb9nr
	 IW8//L6AGZyUsr5+wdyXXTGU9JRI+hP+vgQT9t9McToZig37gXA6fV5NLJ/i65SKGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685221;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=X5yp/X3BVxfaMK2GykktDu0BmqybyXhX4sr95fvsee0=;
	b=OY7P70eE7bq+IxEl3D/Q10OHSGK40r3vuNBb0VID2FSrMfgtqZBPaeqBKcG7GZU0dd9f
	 S4Kk/+FJLV6YhIsGOW7kRWq5TLNTa4C3GDkyBoV9FXG/NhYhHtsV3axiRTP/v/u4OzFQD
	 72C+m8xhi1oI9ngOUaHPK//ccwys45wsnAOyKohejGWTnfFvzIA+8/q6p1HkAQMPRw0FH
	 bSqPtqdi08MyIC0ByHmY047qN8HKoE1PFA8o+qixEBj+BgKgbWiVMOxM5c3YS4igiJv41
	 hFbtLIwMEV3bCErC9GbEg6UR4CEeBQ+KSOjM/9S4crz7X2oaMY+I5QY56+Rm+wXmzVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4846606A339
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797685221;
	bh=X5yp/X3BVxfaMK2GykktDu0BmqybyXhX4sr95fvsee0=;
	h=Subject:From:To:Date;
	b=No3lgA21wJN0Is2CqKa+zF8R8b1SJ1S4L0XG87+rrGfPNSmhNWNmihudLNPgleGWP
	 qTzR/lcZv6BUk6YGwMSBjMjakADkoTShmUF0W/elF9rf75FMt3PUyhb86BlwzcsEPd
	 nOtWEDgOA5tBiRL+jkeECEKZy5x837qzFrDqirc89rNo+M12eqMRSzFj2dciWwv7J/
	 1R2g5TlaQ2RsS7BbVTGbuAaBCzkbxCgKhZLeezy0IMRgvJl+xOeF23/HkcwSmJkHUa
	 Yl8juVPekqZO2DLZIXJHZ81uZ7JpPZEYXvzsUVgxN0l0cnG6goE/QRxy4AIRGbfRhy
	 fvgw8kWCit1lw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D061F000DB
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:00:21 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAA839358EC
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:00:21 +0000 (UTC)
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
Subject: Linux kernel 6.12.123 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sat, 19 Dec 2026 13:00:20 +0000
Message-Id: <20261219130020.release-6.12.123@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.12.123
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.123.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.123.xz

Linux kernel version 6.12.123 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.123.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.123.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.123.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.12.123/v6.12.122

