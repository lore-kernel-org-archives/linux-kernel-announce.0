Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795419385;
	b=1jO38qwPdgGZVFW8hzGmltkKfQvE2Y7ufx8pH+nrhIHtT+Pw4ciTmPFopvN3aiLLMwGJ
	 Q5Tj/ynACCNUyuTPGPyj1L4F/hwRxnOmAtZzrmS+AoRB16EjmMDNz3wpnOZ121eZIhq8I
	 tGjEsXiEk15MuobNHE/Cl3GxvZJWOjnn604RLv4nKfsvHIzYyHkI9HIqVsASKfmabbjr1
	 k9S1LA3ROBXNHhqww7+DsW1o3e3QKi+doffKPV+BFFkyp5mfj0XvToJrBiq8sdAVKWg0N
	 BNmWjalTCefELYGRjvbyDwHFd40l7IxPXty9+qJCQdIbnxMvhudx98+eofnD8voRn+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795419385;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=jCJXNYc9rflYmjZg28EuBpOBlT80xXPSxJ1+5BQI89U=;
	b=yLQ6E5V2gu0gaQKH6NRtd7eOprGnCvr4XkQ5I0VprLugdrvkUlI3XjDnA15i+SLuIZ/P
	 xXVGhnfuwVClPuR1bYUu5BfZSdskTCH1JYvTSkkK6GI0R3JvqI/91FYmAnFzZ4NSa9KCe
	 69+I8nYCZt8K/WZN6DUAlqm+jHeePF/sHdYagCzi+sahtTrmpk9611sZC1AcxfGtfglwT
	 ZLmSnQDq3kZ90YzQ8+bL0R1QvBGvBWqZjxLwDv4/0B6lZDnWVCt+f8oJx118vTjjMOyxi
	 j3f2jMANjj/q5S/nC0PIhQZ7tGoPZA+wunTQ3G33SlRCQpDGkisyHd766tGuIMGP1UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101E3606A31F
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795419385;
	bh=jCJXNYc9rflYmjZg28EuBpOBlT80xXPSxJ1+5BQI89U=;
	h=Subject:From:To:Date;
	b=XBXh13NWOuTHIxkwcJsMMqCz5kl8d7CMjnw3mwXpDIuPjIp9XlFiRwHBCwDh/FL0E
	 wDaYGaSbnL1ls0EtlX/m5BXoOPt6UKh+/WKq/pWsQHnk+Rtf6757jQLzt3mX79Zfoj
	 /HKHia+oN62XM50r4gsFiGmsUkXa0k4VLK12jE5pDkXpXWfqfcfPJslvbuaiRcRTD1
	 Sc9qXluESA0WIOXBRbDN9B2tZCKS0IFmiIKbFIMTtHHdXgUn9Kx382F/AmwxYIqLd3
	 d197+vWDuwL9FfaI4ZlIzVbGM3hsB/ofEc8Iqq0JtN0FaM52YGoZnKfVJblKYkTOzx
	 sh9T5RuY/6e0w==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15171F000C4
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:36:24 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C1E392ED59
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:36:24 +0000 (UTC)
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
Subject: Linux kernel 6.1.193 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 23 Nov 2026 07:36:23 +0000
Message-Id: <20261123073623.release-6.1.193@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.1.193
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.193.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.193.xz

Linux kernel version 6.1.193 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.193.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.193.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.193.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.1.193/v6.1.192

