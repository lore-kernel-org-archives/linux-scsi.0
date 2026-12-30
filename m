Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618943;
	b=h/9oEs9syEb8YPJmtntr3iswx3UQw/UcF/AfTOw72Y4J/6BfGOq788A2QvvnBDjfqc6p
	 39Pxn8F/ymhLJYr1pQFEO7gT0zz4UYmaYUiAcIC20CaGrepCCsdpDmMagIMAsgdD7mjfC
	 jU4eqsQlwAVFiWmQ/pg7ZKq55kLHvSjbCpYFa7JrtSuKCGB/nxwPpjCUqz6ZzUk7qWtkT
	 zTXqWXiYRRfgfh5/KNvKZcRvMQRV+7Gjk8YekqJDeMmBcAtdhpAZ+WkrdaBjZlWjOfP6C
	 BwjbML4xTDt9Imgk+mnj1/BEZvwM6MX5WsqttqI554igsYozctMbDwuuYhmeNurp6uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D1F9ja8JZVTySQYZTSznbNfhBaf9HJUylTP0Pgn5OGY=;
	b=UbmG+W2E0krWEX0BOMJWb5yfZoPEChCGUTMK5NTlwoapJf4Y2q4y3ZpKvdAo590j2RV1
	 N/aMp8xLsvdz5ijr+7wGa0gdEOfiEaXxrN72tkWw/JHXAAyziav0LgCi1WgvJ1XI/T31B
	 Fn23Gg6NFkbETLVl71cZkU9w5S2YHr9oO0+Zhrow07MF/8cvHM3gyOQRQq2IEfIXEqLsc
	 0+ye2zYEHt+x2kOWUF9AqXu0RwW/TcYhZY8VzNWjUSONfiGkZMKYEy1Ng8yMHXrfwyiXo
	 MZzu87VrIk9HAdsjyLdeJJuuMWsfFrkDqMBieQEH2hzSGf4nzSsF6hgzwXYJqcZHfVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4FC1QyK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68268606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 08:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4FC1QyK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E617B1F000DA;
	Wed, 30 Dec 2026 08:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618943;
	bh=D1F9ja8JZVTySQYZTSznbNfhBaf9HJUylTP0Pgn5OGY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j4FC1QyKy7NCmn4NcglewWiMFrT0H3s9dcLQex3l856U6X8Gek6Mz8CvgdTI4B9ll
	 pKLxEZqilwJjwVQNn9iTcz0KxbNRJhSrHeisfkz4gMXZDQu2TvtnOygIKKv9HVjPbs
	 BU1RvMA8PhW/eusvehcyYFPr5507SR1B8vPCvu+tltPSR8wAnlv4FWH+cdks+0TsEe
	 qaXvte4izKBX2aWrncQjAeUCJQVCs4MyahLxEOT8Vuc0UNrRmxtrki3n4gdpa314I8
	 ecHuGUce7Ho8OWsAqc+pD3TMwfMMQclhM0a15zKUzOgxtgsfyu8Jqze3PujGuLSp5Z
	 ueJ4LIZQ6VvHA==
Message-ID: <sashiko-outbox-292475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] scsi: bnx2fc: clear ISSUE_RRQ before dropping the
 retire-queue reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yao Zhang" <zhangyaohao@163.com>, linux-scsi@vger.kernel.org
In-Reply-To: <6B34BC68.4E712C.00008@m16.mail.163.com>
References: <6B34BC68.4E712C.00008@m16.mail.163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:22:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: bnx2fc: commit message cites nonexistent
  bnx2fc_alloc_cmd()
--

commit 7c8010f636666b9e6d5fe5c96c8e6098696236d9
Author: Yao Zhang <zhangyaohao@163.com>

scsi: bnx2fc: clear ISSUE_RRQ before dropping the retire-queue reference

This commit moves clear_bit(BNX2FC_FLAG_ISSUE_RRQ, &io_req->req_flags)
before dropping the timer reference on retire-queue entries in
bnx2fc_flush_active_ios().

> The timer hold can be the last reference. bnx2fc_cmd_release() then
> takes io_req off the retire queue and puts it back on its per-CPU free
> list (cmd_mgr->free_list[index]) under free_list_lock. The flush holds
> tgt->tgt_lock, but bnx2fc_alloc_cmd() takes from that free list under
> free_list_lock only, and it resets req_flags, so the request can be
> handed out again before the clear_bit() runs on it.

[Severity: Low]
There is no bnx2fc_alloc_cmd() in drivers/scsi/bnx2fc/.  The allocator
that pops a command from cmd_mgr->free_list[] under free_list_lock and
resets req_flags is bnx2fc_cmd_alloc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6B34BC68.4E712C.000=
08@m16.mail.163.com?part=3D1
