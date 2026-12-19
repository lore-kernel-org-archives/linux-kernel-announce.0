Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684920;
	b=M+2NvuWtNslowQaDGw1w4tyYv7BlW9guk1TYtJji7ymMisnT5O1F+IqrydzDluWzEuEb
	 LuagJd243pi5GupsVjmSyl8+66SLmKQ3fhd2T0leHSKHVdCtStvmPtEWUMYW0/N5agYmw
	 UaoeRimYO8op20AB0mIMJ9CI5W6kLGUJQ8WedZQ+G7B5b8XYRUPm/zW/nWol5fSJ0Nd7w
	 cl/KffGvaTubc1wqjPSzFQmaRd6TF3zZtJ39ioC6laj4vHkMZ7ibdA7oVa5mcZWcWLUVt
	 bJQltRTtiyv+Zb6apa3SF1w8zTpsUDFaQRAuSLeG1D1rIYr6UFGVmYR2aadZFlveWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684920;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=xu0bAiI9i8AfBWrm57xBTAV38jTdjO5zKq6CEKIG4pI=;
	b=G3W5aZoAzxF/e1N/jYZ2t9WjEzEGfWpYyB+r3gkjG6SgpUQKE2Xrl0yoBQQmgjyn3oYn
	 QFRxQORG8NS7scvMpzNOrbrxleS8V81pKY50X8RON7GhpUUNxaVHiDMFZX4k1/ysXMA2r
	 oFI5fOvDTUUsDQr+SwLTrdgQBeuPaPdFOfBr+m0EUe7RC8JLgpQ7RS1fuF5gdJuvM+mQC
	 PPKHCG1pzcDFgvGVWzvp+KSaC7MaTv1fOtVtsjSwyqI2aWvJdtat+p4ZiUBqaUbaHBX+4
	 Px9hse92se3HS3ohpCrHUWj717T5ecykWePe5Ir/64xvmtcpshJVQLNfCEMzdpwZwIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF2E606A338
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 12:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797684920;
	bh=xu0bAiI9i8AfBWrm57xBTAV38jTdjO5zKq6CEKIG4pI=;
	h=Subject:From:To:Date;
	b=JonUwxZJF3drk0AsrqQLILm8HxoEj1uk2/yRT1ffMsPRu78cCdqXT1cmxTDbZmE1j
	 MsGbZO46LjJuPgDMiOOjjsgl3v7IC134v8qP4aT2qLkfKCOdCU8kPo8lp7A1deWrnq
	 3ylro+3Nl0l/9MShphTyjgvDs7wB15ZZN1WqMj6ZgjE/16kFDrvhyXjvBJppGAZUyq
	 bVNUCA7O4oM1kSDi6f8SwXDFWksvBoH6cXy2uw/MqOvRyW+gBbQmpT9rt8rPjQpgys
	 gfIvPLR2uQa3fGra412RXUtHUaPyXQeggnzkL+dDwMlFDOSkHJ4XRACfM7jxfOQ60C
	 IvqUcNxrpV1Qw==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 218981F000DA
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 12:55:20 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ECB8239358EC
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 12:55:19 +0000 (UTC)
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
Subject: Linux kernel 6.6.166 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sat, 19 Dec 2026 12:55:18 +0000
Message-Id: <20261219125518.release-6.6.166@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.6.166
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.166.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.166.xz

Linux kernel version 6.6.166 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.166.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.6.166.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.6.166.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.6.166/v6.6.165

