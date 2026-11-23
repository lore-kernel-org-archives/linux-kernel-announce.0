Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795418430;
	b=PKhYEbhpNUzY9xab2QAcKtiqwML+Bl5rlZYNaG195N4nqAqymN6NWcudOA8x3QHZUdK8
	 zOA3PE0dWbF3kekgtIgYHfbOcMsI+rSTFfqA+G8o96xb+qIbHj+YUwrsoGw6psnndvYL1
	 Y3NubY8QPqXO/YxMtOAAmx80FdCAs+JOEb75mi/hVjqRsU8sfzIi3bKlGfQYB0fvnTd3V
	 H3Nq0FQaKr/0v6XytsHYqk0gImSZeI7088FvJwg9jqzIZFZvCjbBSqOn7RWHZ3qSwSSJI
	 PaJFYmf6W2MCbhgxXc1mZIlz6J0WrMdaCyJzsaJ9timT/3QH7n/GmvTs37HwtB8WgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795418430;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=B1emIG8PoZdHwzV6AxZerF6J0ziKgBQRBZzX4K2s19Q=;
	b=l1qHL2zzNpVlV3BvfDocKwvfgTDsmGSsehiYho3cFItSkDPZ/9X02obcEhHMaEePTNAH
	 jYMlk/LbmiLqmgymrrSxFbBjTCyzn8AudwXnWH4Xk1l3LAdQh7Zx2QoFkyngIygqcNb68
	 CjAuZFLQlWWQ7qo9Fr9iIVvtsRWBLJ3mMAro9Pz8SV8Vwc5w6GdAZf/yvk9fqO7Sf8bxR
	 zOhIMOt3XJA5gHhYUprePty0O7Ta1k00I/1pWho1vH7G3KAxYcUz2RPihBXn03rhV9VJS
	 rku8xGhu8LCHsaV5ML59m8CmKYseRbEEdmR3kW1O815cJx0Qbqnkgezx8GQk9EJXpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A389606A31E
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1795418430;
	bh=B1emIG8PoZdHwzV6AxZerF6J0ziKgBQRBZzX4K2s19Q=;
	h=Subject:From:To:Date;
	b=AfTrflNC/vy9sukBKqABYafU15lLKA0bFO4DPEpWVs9N0A3grAOPymjJZrsny5A2Q
	 RPvqjN076JyTODNBnQ7CFFW5ohGSygoWyO+6pd+qApV1lhCnTIphp5TtMbhwUE3Adf
	 +B2wXEKNKsF+0jmgQBgK1jm167aJ2FoygDpkJ4ALGWb6doR7U78psWlC9XD2XfcD16
	 WWjkNmWh+WZXOIhYorgLcYocxT2S8qSyN3Q/iIvi5KIeulozSbKmoJvNdZMH0LE0aH
	 by0uLU2lpvb6SlU3xOK3JhQXKkFD53GWG2zFzX1EfaHw2x3sHWIGmilHTzh6wlsA9z
	 fJVEiJnpQQpug==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A091F000C4
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:20:29 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7A25C392ED57
	for <linux-kernel-announce@vger.kernel.org>; Mon, 23 Nov 2026 07:20:29 +0000 (UTC)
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
Subject: Linux kernel 5.10.275 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 23 Nov 2026 07:20:28 +0000
Message-Id: <20261123072028.release-5.10.275@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 5.10.275
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.10.275.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.10.275.xz

Linux kernel version 5.10.275 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.10.275.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v5.x/patch-5.10.275.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v5.x/linux-5.10.275.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v5.10.275/v5.10.274

