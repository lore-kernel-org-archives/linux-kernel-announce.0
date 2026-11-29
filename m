Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992349;
	b=13DgWuiA3e8CTZ8Q2Z+D4ZE/cqA864j+hapPcoeb8NARlJnXJpnLbaO95giBFjETzaZ5
	 +x6MQVOa9gdbUkembnJ0Q/6GdNngJOY6x82FGXEC1uzxDt9oYhd72tQd27MevQa71BCql
	 3BT3a+ticGEsw6ae+5wH2VfdcRWN9YKWd7M4/5XCFBpfyqM+c+xaPyWmC/UWmG9Q0iF6Y
	 v2uZOz5SWAFZwmUnGW9WFavs6RMqAPijBqRj3U1j0TCWVJo4PuVZScH9EA2pKGy8Qxgxc
	 wWbD/TkbgVt5rA3YsrXjgfwrYV376fDN3ZNhtbBbIEtuAM9DhugB5AXp5j2aKaNb0ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992349;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=MXSVFLMp0vqZTFNDe/InHc+Q/m5rABRHKViHQdxMeQI=;
	b=Y81EAkelC/+S3RSasuu8gYsLTRg9wGt8GJu+SQFUrKixpR+D7ejd81wNUixhgTIIg8HT
	 /FTS5C3npaSnN+VOoU/14vSCcj0T9umS3gzVfE+h6iN7pFfbQYHapToGT6XQ5CfCuOXqx
	 ruUmUgtSYQiwE2mQfYY8moI7wDF+VaPRlea3LU5Piru7+hojUsolv69Bx/SKV9ehFqbXt
	 Gly8vIcITPxaA3Gz2nUBEvo6WvpdGWkXHrOr4QBTY2XE45XUhnMTRdJpkpcjC8du8oVhy
	 HUPcrg8tfDM/j4E54KXohQoKFn+neAo77++xNueu3zojJ6VdZVF9Wz2KAwn7pmqBOGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD08D606A31C
	for <linux-kernel-announce@vger.kernel.org>; Sun, 29 Nov 2026 22:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795992349;
	bh=MXSVFLMp0vqZTFNDe/InHc+Q/m5rABRHKViHQdxMeQI=;
	h=Subject:From:To:Date;
	b=tx1D3sR//ejZVGCTOPqUsHFzGUT0sBO/vNQ7bvFUh5B9e3BDZ+qT/rkHclZO8aOx/
	 vCCtt+k43sN4Ww6G5iaPrEnyw2egEspV5cvnY5DV1ukRZzAJnP+jdOdnQyKl+5fcX2
	 vISyCG1S6IvJvw5syb5188w8PQuXc0R73iOyiJv6TUXWg55OAkFNDGT2WQ0vtCSLBK
	 inj0Hqjvi3qHu0RXD1nH2NT+QoiLPuz49CK/93tnRU76atSmjiC2TzBaaZAlJ76eQ1
	 8CgQqnaN3zz0Jpk5NR3ZPva2HyzZKNmS4jQbpKh5uFq07Nac6f2zIzplIkoxr27Ccq
	 EMBhns3p4z/4g==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207E21F00898
	for <linux-kernel-announce@vger.kernel.org>; Sun, 29 Nov 2026 22:45:49 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EE1DA392E9ED
	for <linux-kernel-announce@vger.kernel.org>; Sun, 29 Nov 2026 22:45:48 +0000 (UTC)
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
Subject: Linux kernel 7.4-rc5 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sun, 29 Nov 2026 22:45:47 +0000
Message-Id: <20261129224547.release-7.4-rc5@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.4-rc5
X-Linux-Kernel-Full-URL: https://git.kernel.org/torvalds/t/linux-7.4-rc5.tar.gz
X-Linux-Kernel-Patch-URL: https://git.kernel.org/torvalds/p/v7.4-rc5/v7.3

Linux kernel version 7.4-rc5 is now available:

Full source:    https://git.kernel.org/torvalds/t/linux-7.4-rc5.tar.gz
Patch:          https://git.kernel.org/torvalds/p/v7.4-rc5/v7.3

You can view the summary of the changes at the following URL:
https://git.kernel.org/torvalds/ds/v7.4-rc5/v7.4-rc4

