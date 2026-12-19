Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686120;
	b=m4dnXAuNhD77K3ltwIgln9THzWSa0YYOupjq3945kKM9O5cRFZpU9oMjcU4MZKV0jBAI
	 VEsaQAv1SZHydSoKFvCdl/fk5Lyyd90F0eNUNB7b/D2gJsnzwCKbXKV11DskHpjQwPcZO
	 xanZoY5/3ZF8QmRHtyCjQbxL+JEH1Yla1GxwOS8Izc3/un2nQNIMUglpuJr9xNvMbeO/N
	 VzACGFJf54BNaFfAzWshwDCmzu68GehioW+hh/t5pziwiHnnu2otZOZUh5w8bhmFRRF3x
	 OAMFcGgN8glocwEMQzPrEkrPrHmWfuhzk8psQ4v5N0jh336yMQ5AI2ShyFdOTQPZXJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686120;
	h=DKIM-Signature:Received:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:To:Date:Message-Id:
	 X-Linux-Kernel-Version:X-Linux-Kernel-Full-URL:
	 X-Linux-Kernel-Patch-URL;
	bh=jZBK61QnBBBjIlnvpqsFnuFl5W/20vJt8RhJD+sHzME=;
	b=WPuxnHOou7cwcIa8SymO32NjmXS4LUH2FrlmvePDlX9Eza/L40y8I3IbfnVe+ozcMDNC
	 bOEjnpr8z/qacEUBshSSnxfimXSSs3UCq1UxC/VnY5HwCqLQUCka9GfLAtnO0AlJ7yWLD
	 DOA39Xm65RskXTPVLnsxgrFhd2CM+D+4fstuiDfEHhegX5MCmS5GL9woS8noox0EGhjEK
	 953xYye23b4gOZAEBq4DHAfLhV6/XssknvlbHQ6tHxXcI5lT/vN3Deuo8zuGVMb2zIHLQ
	 2fgBQgg/ZYXB3Qby/I9SmWNlaegrrfct0qFRXbb5CGpxYhjS6etljt9QpkJOvHOXb9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03F5606A336
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.kernel.org;
	s=subspace20261015; t=1797686120;
	bh=jZBK61QnBBBjIlnvpqsFnuFl5W/20vJt8RhJD+sHzME=;
	h=Subject:From:To:Date;
	b=knsTZnpzxI+j3MXXImvZCGgJPPZwjE4yJap4qC4FEfZF9hny0+m4VgDAEGd7ucSqg
	 SH61qd1tojWL32XEyfmZTHImPW6/C9DSxXaXed1yPW0quKPFii4OtvSBlsCgkcG6MZ
	 uPs+wO9eRpt/mFft4cY26ybs2oODuS1HVLr9QxlpSrwsyCkLU3FBLNZxsrz7+5yHum
	 T/ObHlwgJEx8T4Aq87uRWi2E7UD27XAQcMuHSggRj1KbIISwifMRwILbpKn77XYH5Q
	 KJx1v6pbpjBErBWXPbiNgCZdgrPvlqPk0KO7K8BpEruv7YuFTT/jZMB/n6oR8ihVgY
	 M7x9vXogxnQ6Q==
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CE4C1F000DA
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:15:19 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7314439358F0
	for <linux-kernel-announce@vger.kernel.org>; Sat, 19 Dec 2026 13:15:19 +0000 (UTC)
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
Subject: Linux kernel 7.3.10 released
From: Linux Kernel Distribution System <kdist@linux.kernel.org>
To: linux-kernel-announce@vger.kernel.org
Date: Sat, 19 Dec 2026 13:15:17 +0000
Message-Id: <20261219131517.release-7.3.10@kdist.linux.kernel.org>
X-Linux-Kernel-Version: 7.3.10
X-Linux-Kernel-Full-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.10.tar.xz
X-Linux-Kernel-Patch-URL: https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.10.xz

Linux kernel version 7.3.10 is now available:

Full source:    https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.10.tar.xz
Patch:          https://cdn.kernel.org/pub/linux/kernel/v7.x/patch-7.3.10.xz
PGP Signature:  https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.10.tar.sign

You can view the summary of the changes at the following URL:
https://git.kernel.org/stable/ds/v7.3.10/v7.3.9

