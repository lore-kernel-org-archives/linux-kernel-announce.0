Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109019;
	b=hZhia+f7g3G8u0s08iw+sGagB0OMGJCABmvhJmcEfS8mhASp4cEQn6jptmDBwCXpmREp
	 CBa3QuT5GKNQnSafv+lrWkIWuMiUpACCzcSPvZl0aQKoVXpZj1cIIw+hya3A/ASfcMtAs
	 zzWc8H9kZVlHc+NAK8YZrh8FTZbe14k1vF9sTLLqH533GQjBEV/aBsDNHlXsinPwKcU/C
	 aFdrbcFT+KmN/Q1CuIv5oc/Czb7Ut0EWQtwVo0EJEIFoORKV6zaVu/8JrMZn+27X9pRgH
	 r2LBqmNBOZ7tpi98wZ69qDRBCCM8smqMo+QL7ZI9hPdfxHhhf1ZiMM+xM/og57Ku0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109019;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=mVgI93WuX1lDwNKKoZ708FOvdz+zkZ84sk0NZxGuK30=;
	b=n6Ce4w46UcKnH2ULukIxDzUEqhnq7dUT/Z1I0WuNwqef2L8Tv6NL/ezD3NXJ96alYcFL
	 AfXy6Dc7Xcxy++ymGvYqRq6uXB/WCI9UNCRX4Ye8HDhvBACFl98Z+Mge6qAO+yzPNCD3+
	 vVR5jTekwO01AwZuTsOkyVo8YYVINibFoz9TCtw7I3n1MvUP0CIlxOEo2fqnweKDNNWMk
	 KX4lP7+Ec31HQUHc1VAF1FgeHlqYUs7RAI3pks0vtzvrnCTRGfy9DOVemSY1vCgz0lpT5
	 +Dg/lmtY07AULx0i+EFqf8FKvIjbAjRrU7F2c69e6TWPipLedI7wQfsKYpi/9PnmYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32883606A6AE
	for <linux-kernel-announce@vger.kernel.org>; Tue,  1 Dec 2026 07:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796109019;
	bh=mVgI93WuX1lDwNKKoZ708FOvdz+zkZ84sk0NZxGuK30=;
	h=Subject:From:To:Date;
	b=LNdmqWWMNJcokme8a7ycrOT0BCc3OLYIQxWBzntseeEWZ5FbYobaNZNhmRnt3efMB
	 eP7Osrsi2RKGA72zLx+pYBBsKF82o3ONzE2bVKL1MwV6FTLCYdYp6IqqJ76AU6tTNr
	 LeR11g65oSSGMkb/KJde9F6LKKSLcXfNS58bP9vqeBL76uyCa8NcmKgdRGHNQrj98g
	 Py6OslLM76CcTvfdp6LdbK7eS9RBEm1QMe7XGaI1uypm5u74BvemwsLTtNg5aHsiRi
	 bxE+tZTAaNMbwj1tA6hJDoty3fVPDr+Mj5j41dA60Vy8xmhDL+wqxoKVjjwagx+Kmo
	 2J/6cGv9/Gguw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D792E1F00898
	for <linux-kernel-announce@vger.kernel.org>; Tue,  1 Dec 2026 07:10:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B113938068C0
	for <linux-kernel-announce@vger.kernel.org>; Tue,  1 Dec 2026 07:10:18 +0000 (UTC)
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
Subject: Linux kernel 5.15.227 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Tue, 01 Dec 2026 07:10:17 +0000
Message-Id: <20261201071017.release-5.15.227@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 5.15.227
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.15.227.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.15.227.xz

Linux kernel version 5.15.227 (EOL) is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.15.227.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.15.227.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.15.227.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v5.15.227/v5.15.226

