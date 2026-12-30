Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636218;
	b=lVrKuZVEHjib2CWAhK3M3ujV8T4zuFKO0mRJLr+baW8yTbMuhDVQWxKLa5MFqDpUCRCJ
	 /et+5BSSoyEbIrp35qNWY7UgPvKEZohPvhKX98BNi7WAqU3FRTkGnt2Wg8NpVCU9fVoT7
	 X4ODIqMLDptsZnCbKkAIIJZHYgeZXK9BOjH/isrjmYNCkZMlK746qCoNfQBnC40n6w1Yi
	 LVS9Bk3UEjqANzNBG6bwiBWNOeL6myD9aS9OaAtDi532mki2KKk7Aom6uNFoSTzX38r/d
	 kHGczv4nuA/7TlYeJOiQqAs3/YN8etYDSg1F2uR/4Rkbcfg+WGk5wHRxFXGTph7whqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636218;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=T2GLjfdlk0/pAPH5uAsoldu3UfR6TXT4t8zervFYAn0=;
	b=r/61kp400JT0XQUYKm29AmI51mVR/Qtini4Hazjg2J8aSzXf/F3rxMJ9yKyjCje5bsW8
	 ewwa406QLXi2JbuK3HGOVXWFxGaDZvc5Il8f2+AZuVZhI/y3r2oUUJE+H/a7ds7U1916C
	 oOODFesACCV7l6z15uir51rPKgN58jI3B5kY42KGPPkWhHZ2oHY4mbRg8XpUxhA+x1XmG
	 EoVUihoRTp1TFj8Qs3cOO1fv1X78O+I9hUsiYnj5qHFLlnoPEZxpXspSJEY3oB2B4jdsW
	 tb9xeprwn265ufSjyNUrFp1Kv7q4YTB5OSLaaog2VmKgrijP1aFyzLFMmEOgHQW8Nww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8888E606A31F
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1798636218;
	bh=T2GLjfdlk0/pAPH5uAsoldu3UfR6TXT4t8zervFYAn0=;
	h=Subject:From:To:Date;
	b=TC9IKijlQMuuB2nRCjNmubnPDCnrUDdygdvOV+TKNqAK1OhvIa5ajSK4YEkXaZ7xW
	 OqwNCTI6K5r2qQcmEkhKp1jy5ZXTXTCQPpXGmNuDgl1lK5unII3M1lDlDWYOIZvbJv
	 x1i0cu8fkHzl3AQCvL9qxVL4EsKwV0gem6VYbsFkjAuECd2D9nkTGY6bu7Xdifyihs
	 OyUeWBiQHvgEwkEjQ2g3eDiVFlVlEPYSCGeaYDsI2vVpr7JaG/C6ZcDNkqNy8BDL43
	 11OqoAvuArwW17keM8zisFcAcs5EL+WVxtjkSC/JkB0zSJgP2kKLnqO7c8FRDaRKQ1
	 099DkZTnC8iQQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2465C1F000D9
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:10:18 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 0222E380820F
	for <linux-kernel-announce@vger.kernel.org>; Wed, 30 Dec 2026 13:10:18 +0000 (UTC)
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
Subject: Linux kernel 6.12.124 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Wed, 30 Dec 2026 13:10:16 +0000
Message-Id: <20261230131016.release-6.12.124@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.12.124
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.124.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.124.xz

Linux kernel version 6.12.124 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.124.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.12.124.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.124.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.12.124/v6.12.123

