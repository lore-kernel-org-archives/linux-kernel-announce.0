Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795421150;
	b=U+Sz7u7kIm2qkz6fsOhQ5EaJ9C8JGZBBBWFbrEdIJPQDTFFvpp92y8SvxBMTOECvXqhm
	 9QW1sJT4VSpBBL/hRbYPRanRVW7+tnEYT7Y1jCR/HJPDbCDn3GXO9sQXRXSX1OpdukVp3
	 RGRvVOTb9qi/hJSpE+uRh4g/o4UTIMfNsrnGST7xSfxqY88Hc2pRLCQWaCseyQ4Cibx1F
	 tBaC64j94iHFYOcG1L6GpWaHs7euSl8Wfa10XeQUfks+YlS/lWS7sY0C7jo79F28VUieN
	 Tkmn6WF+khMgZtWRnbQXvGcAgAJgaheqbTJbejSME2FOqHyDu3TB67kd+Pt8r3tV07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795421150;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=zv7BMDbW40/78E8keRZ0S/emtJIBsxOHWP3slIZawG0=;
	b=YjA7KhRGZTqrg51px9g/TFlUAyxrTJRALEAoGoJT+F0oNHBrTb43Zve9l5ahTmtQP9ng
	 uFk4qRTW8nNjUF8BK040J1IwvIU2YTZDSszgYw6TtyraWdm9cC6LCP84QXtX+S5Ia6jSb
	 Jnp0k4vZZPw4SatbK72dmr4Haaa4e/ewPXqegFh9lOqdhQXRhKOzFfjRgEIb5VSGXucHc
	 4u3O/3rp9rtizVs7CqDl2RQIeH+g4+49ignPSg2ZbYYZ0mq2kXxjnRIE2k/PRj6UGHpUJ
	 w83McgGWm8oiRmKUoc6hh0BoyfMF7cMmaXNDS7rT52EFSLTFrqRJg+nuFDzawoJAH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1D1606DB58
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 08:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795421150;
	bh=zv7BMDbW40/78E8keRZ0S/emtJIBsxOHWP3slIZawG0=;
	h=Subject:From:To:Date;
	b=LlSqNO8A3/apbmmWgPx8ihwm2oxZn27VDhPFMz3zM+qVgclDylpm4fI0h+lW6SLdb
	 fKuDCou6lF1VM2hYuZ8lcXK1m/b1yH8khQrqsFh1h8l7SdHB3bJsUv4Bm8XChfuOYF
	 POTf6sF6X0T+EG2KipPARzP5C3Gxh3EGZuPGU9WLWXyW+CghwHI4pHcJQWBjNkEPpP
	 y4YoPgMfKvxQ+P5Dq6gc/AlLKCHwWetUELkZC8HOUJU0bXu+0O0rnned7kqgUE+8Rc
	 BCPI/2TMDHbIePANMEeHx6h/L7m4ZwpZNhYOPcpSQ8yhKAbkrCr8XyFmvcwYHtpBBO
	 vdgy7b8OxiVeQ==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432081F000CA
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 08:05:50 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3A2D3392ED59
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 08:05:50 +0000 (UTC)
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
Subject: Linux kernel 6.18.65 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 23 Nov 2026 08:05:49 +0000
Message-Id: <20261123080549.release-6.18.65@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.18.65
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.65.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.65.xz

Linux kernel version 6.18.65 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.65.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.65.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.65.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.18.65/v6.18.64

