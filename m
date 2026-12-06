Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531120;
	b=w0SF6ruAJjVbz/g6Z5pK5n1KbZtgFRPSwkDCXBMtuUc6QRKi82dDXQfzHXMjTFWYeo72
	 lSYi14lE+aQm4tZ6Y/lP0NteWb8gHxoL+I5WcY9RoiXE58h2ryGjEWNJ8E6147rAha6op
	 NJEtNW6CB6XJQIVAwJnhgC+gxBzmqzrht+lV8XXDY0CP62YLVA0Ds5Ox6SY7PTzUokfnr
	 1AaduQpj48ctyfO8eNY/yuRY6HCITMKAh/LMZbZbCLUwoeLMR1XHIJRt9xaNvYBoNt0If
	 0f+NakAHfxLDded3tfv8gyryur4t0Etu+18s4ySAwQRzGaSPMz0/ue3OvLg+0OUNG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531120;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=o5RaG74+zzS5UMT5VREoI728BlvTRU0bRUnj1dG+tqo=;
	b=I8LuKWhuPF5TpOhaf71iviAwa2qGBzZLUmGZdRDYHjfnBhv5kMqndfn0s+SB0oWmsyRk
	 jZ1oFSXKb8yNt5I+Sufiu2ptaiCVrvNY3zeIW6gfKb30A8cUQTs2JFz+sGQCspAPirzRq
	 3qVk7TQVaydbXGfETdrPchIJ31917cu1Uy8nwFZh8a/f0Y9nmu3zq81boP9QX6UkqdysH
	 x46t5j1hAqfmK2vl3yZBN1iezOXL4IAwfuRNugzUeYvQTt3IYNKsM+pT15q4SUReOx7yn
	 oFxP6I//0sYhs1cDIOhUWQpOVdMUbA8sqSQdfisq09vnt/YCjQarv228cJuFGV+VHzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D81606A330
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1796531120;
	bh=o5RaG74+zzS5UMT5VREoI728BlvTRU0bRUnj1dG+tqo=;
	h=Subject:From:To:Date;
	b=vUKEs94BnEdv+WHyRMPdOTb6X+0aI67CZqwy4Q9xFLyGNgeZ08i67cHP07emv/SqU
	 fBaPMBt5mu5LWbHCmHJPbqqgnnwTM4j1LF9BLagowSNA63ypUt8MjpOrDrwoJf+Qk9
	 xYBC7tZx1MoUbV10H/y/2cflUBP+a9DDv55GyOMrUN0Qk4SOn4zvqyu7hxrhIF9kOX
	 h9IjqRu1bCgTC3/LYcbRIHUggS9A1mOq24Wg/gO8bHxKlBzMonSoWkmnvLdtNiF1en
	 LthAzglBk3IV2rnbHtCUocZ26Ve4daGV70DxdJ7esozpZqYNI6BZIPvp2vYhQf+0p1
	 04F9RlnnhXwog==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657441F0093B
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:20 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5994D3808236
	for <linux-kernel-announce@vger.kernel.org>; Sun,  6 Dec 2026 04:25:20 +0000 (UTC)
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
Subject: Linux kernel 6.1.194 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 06 Dec 2026 04:25:19 +0000
Message-Id: <20261206042519.release-6.1.194@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.1.194
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.194.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.194.xz

Linux kernel version 6.1.194 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.194.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.194.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.194.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.1.194/v6.1.193

