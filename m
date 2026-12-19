Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684620;
	b=SAAnAoTlHaHHdCkqOaPzkXojk4evW++2PxP5Tqphqm2ax07GX8AUJD2mgj5moIF+HVic
	 koR6v3vRwK3uFA1nDOy7RAWg9Fgl4/pmCZRp3/JCybIBCSRGfC4brUEa+LiorvczH3tte
	 wEGu0dytprmNfMfZumYm4NZ/S/QYM8DURM8szGfBW1+XjeBgURi9mRZQZbVhmmpYA6Sxf
	 PPYfoGBHEgWvR1Q6XpnVP9FwLOWyolkTbGpLwMKJb0KXwkUF52lXF5C5bS4jQMcbWgVVs
	 NihcjG4DREABBhGDz6Mt2oW/RWTfiHDHTFnOPFOk0n6Tsg6vVB6t3IrXqkp4lfkvj0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684620;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=9+huLfvIci53iZuJdw1bhEQIHqq5Fc5kCjkQobchYKE=;
	b=nItfOjPOjg7gwGb5gVBkn9TP3NKfUz03bChtWLDJumFzxVdBb7p5+ho3fconJpU2murM
	 kqC4EEdDX6sV0iffLNMzvNI3nGSO15uQSv1ebhl/mOVXND6c4G2hSZ44QHgJMuUkPcGG0
	 Fcfx69WBv7fRYNNC7B4m8V1VL0QsWPtAjZ/iMdZ5OnKDGxeaqOfiXbzUVc86giWk/r5Ij
	 RvI0pUFi5KLHTlq2kniJkKVZKZMjFVo8MV9iNwNlgb1ZaJBZln0FdQ2FJ85wxeJmm+Qbm
	 Kqbps3cbdfkSWaPQMtmz+D4nOfLCQR2hyV2Rp1twPC4BkbB7/e3TXWAD1cfBhJ+zILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85DD606A32F
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 12:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797684619;
	bh=9+huLfvIci53iZuJdw1bhEQIHqq5Fc5kCjkQobchYKE=;
	h=Subject:From:To:Date;
	b=rbqM1j0vXhZZYlDH+/IkJ8HMvCC/jy8R7n+q9+IUXZ9MU9IAgGEbti+Z41mfwKmad
	 5SwI9Ilr8owTwXTrEu1WGM7l3T14A4onTlCpn9kfmTGo0ASEVtNEXfilhKJrZq2hUY
	 npxCQlWMMI4C/DgGzJJERvP0QkkvJ4ipokFRB5JIqpkf7xX6WrdFdHXQNzK7QyTI50
	 bVaRP+uMeUrPukIAZaqxNyHQQWMlFSrgoG6qje0GxQqFFoz7/mhQO0ATkPx5KRxwTk
	 nifaHcCV2yOCS7EPtOTqlgKp0cQnn5vhddBci8i9chowZV11nkSJurofOkEu3Y0cky
	 jXz5bAyVYAhhA==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952E61F000D9
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 12:50:19 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 72C6639358EC
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 12:50:19 +0000 (UTC)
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
Subject: Linux kernel 6.1.196 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sat, 19 Dec 2026 12:50:17 +0000
Message-Id: <20261219125017.release-6.1.196@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.1.196
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.196.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.196.xz

Linux kernel version 6.1.196 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.196.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.1.196.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.196.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.1.196/v6.1.195

