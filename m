Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261920;
	b=dwNzfqnTJC73wuM802HzoomR/aF7s4nsWuUyRUhNkeRoLuetdjEj0pJVxO6u4WxCUZXB
	 Q+DUVnx9ZgbpulrGu5+oq2WCYAhbnKA4HW4NNAXHxlkxTv+jN34oX/069C8EbHeYOiiYu
	 LSs2Pqu9s5tJUcnQ9nEp1AcCJyGiy25i6L9zQmwgC/OdxLtaR4rLJR28AEWTzf63xD8LW
	 lsuR1+82pLDp+espB7+SZQOY7Nr+odV1o+c7qykX7SB1Z2kigTQswMjEyd/FeNEUOD8ja
	 y88QAf2fFtpkjc6FgoTm2zPkYcmCndBPTX7ZdWvoQzJmm+/s4mJ16O/x3Fnr5XduIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261920;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=dpbZJ4FIMbsGpqXlZZ3hstRbrYo1vWveGs5QgzXWb7Y=;
	b=wdVNSbZbmvqZ35aZWFSFkPYJ6uRCrxgpstOLhmaB6/vEai/a+DdJO7yo3TvTX43x+ezf
	 hW86rt6RdrzRYOa0Kavbj27JrXsCeu+aTkoXYUOemVVglJSvnoAEyTZldInSlnPWlLFH4
	 0bBhiVYzEgxI4Oud3dP2AU2QfIqOdFZ1gResfi/yOekaUT5xPtMz22HNjSQxPcCPaBlKH
	 TYwAE5o7EaGlezViYpaZZNqHOv2rGdU+xlMkCNM39WyfWsY7QxawEqojcsPH9BQFg7UKi
	 MjSAvG3b/bXyxySO+qNWytaPqRh0FpIb1YsFtAXMMcpLOdoioy7dAHPiqCoEgSXHyLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44449606A334
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797261920;
	bh=dpbZJ4FIMbsGpqXlZZ3hstRbrYo1vWveGs5QgzXWb7Y=;
	h=Subject:From:To:Date;
	b=AQhIZz7K5TT+IULc84+XyPsQb8J3b30DqLigvpK1kps9U3r/qziTuhJh0Y0lCjnA5
	 y60ms6Fo78to85qIS8EWo2eeF2Gv1+g9wfMW2IYxncO7MbV89HLrNVw+xcrUqKWDnp
	 J1Xr4d5sFvewVR4bdo7PfL8i6UebvyuA7K16psa/1/eL+iLtQSmM+ueHncw3u4jE+P
	 LD2EF1dWN42YVYvgfd8WIq0vBrQPgiAXR1qy5hSuo0+fGqH0KrP3ycVGN3y9gnxX7l
	 cPi7WZUH8GAMCTczdrIGJs7P46DOoLhviqzW9a0pIpneH84uXycP2Kc7YSgbmmG2Ye
	 J05/XZh6lgw1A==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC6E1F00936
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:19 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3AD73808236
	for <linux-kernel-announce@vger.kernel.org>; Mon, 14 Dec 2026 15:25:19 +0000 (UTC)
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
Subject: Linux kernel 6.18.68 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Mon, 14 Dec 2026 15:25:18 +0000
Message-Id: <20261214152518.release-6.18.68@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 6.18.68
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.68.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.68.xz

Linux kernel version 6.18.68 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.68.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v6.x/patch-6.18.68.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.68.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v6.18.68/v6.18.67

