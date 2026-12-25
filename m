Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186456;
	b=gCnCOjy0CDqVSzeROyXOILfIRjt9l/RDUcznfpCw8aEdZPdzIDgGwsC32MwLfURR7YRB
	 hMfE5qxZ3SaHoByIYiU7jN45qNeTqw0J4dFfoltHZBl9kuxtwwWuO+v/OypSynmSW6Pew
	 BMqjq7qf1PCzL3HBzWO4oaiK9/QgG5RP6PZXeUK12vvcr5RcJAxjHyOT7pYyBi6LRi8oO
	 +c5ap1NcRBWwJiX7tgqllQSiprjR7XvN9kLvopxQl+vrFKmwomH6gYdSt2toLvZT0EUxO
	 inkzB3JKlYuncgYzvdSubWPV8BlK56qVhCQb2ckGmv4BMnyo3AJOSlCiZ7IxrKU/Jsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QAVH6/9pZooELtdNZHZq3GJlvTQ37wEzXoO+3VzEc9k=;
	b=gqoG1L+ZBtFk94q3LjZQoCMrs9xDxcfnlLZ+NzYeBdnPUvmVRzc97TjmeTppbEvPO/5n
	 Zh4ZJjQ6aoxgOSIwvTo3mizfusNrpIDqG3D3d8sMRk3HPiibIYF8xdr/ZRMAyoeHlCnlk
	 06p03bZw0VB7bqrZs60V9d3XMXm5uq2MTSUf8xldeTGyMU7hiXIwGoCr5DbDzSr5a8Fro
	 O6glKGVSGa0qKAtKeA7Xw/djVjXBZObMYdMTOdQNG9xx2aYgRP1JJQ9VqcW014VlWPder
	 cc18S6b6xNUy3pfHOjI+OTNaR/fzC1W0mZDj7Br93xCIDjv9iMFqyKF/bN5TqtFV8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnyzIvpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7102606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 08:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnyzIvpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B96C1F000D9;
	Fri, 25 Dec 2026 08:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186456;
	bh=QAVH6/9pZooELtdNZHZq3GJlvTQ37wEzXoO+3VzEc9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EnyzIvpXPcrr0Mp8atPeg+aeKjfFAOCDnviHO5z3v5gnNSXmiQqvL0IQ2+pHRc/D0
	 5hT9WeZL2gjBTeDGKojjatr2cvvArcyOZ9fEJ15p4JOtKTGQsJsKd6d2wI9BncuF/g
	 7PRnyQp9mWS34rneKdDoHbjJxMzqyafSnR9jvjVVy8RZ6bWitQjMO460CMuUCZsU6a
	 O66xoGFbNPvU5uLzuNnL6LVUnkOPkVhvDrE0FKzfi+Kk7FjuyLugsdNTk3iH0DapbN
	 BkQ/7zHv7tMn65RwJ2zX72S1GaFwybd1E5EbyefL5VMByEe2ptDNwkra0QtT9fK3qR
	 dsZyYqkGCFJCg==
Message-ID: <sashiko-outbox-288052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ipr: Fix host_lock and ipr_driver_lock ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225080628.35861-1-ginger.jzllee@gmail.com>
References: <20261225080628.35861-1-ginger.jzllee@gmail.com>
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
Date: Fri, 25 Dec 2026 08:14:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ipr: Fixes tag cites 1da177e4c3f4 instead of f72919ec2bbb
--

commit d3e8d7848a70a173c51d0e7b9d624154d5c5020b
Author: Ginger Li <ginger.jzllee@gmail.com>

> scsi: ipr: Fix host_lock and ipr_driver_lock ordering
>
> ipr_halt() takes ipr_driver_lock and then each adapter's host_lock, while
> __ipr_remove() takes host_lock and then ipr_driver_lock to unlink the
> adapter. A reboot racing with adapter removal deadlocks with interrupts
> disabled on both CPUs.
>
> ipr_probe_ioa() adds adapters to the list under ipr_driver_lock alone.
> Unlink an adapter the same way, before taking host_lock for the sdt_state
> update.
>
> This potential bug was found by an experimental static analyzer
> for concurrency bugs.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>

[Severity: Low]
Should the Fixes tag cite the commit that added ipr_halt() instead of
1da177e4c3f4 ("Linux-2.6.12-rc2")?

ipr_halt() did not exist at 1da177e4c3f4 ("Linux-2.6.12-rc2"), so
ipr_driver_lock was never acquired outside host_lock until ipr_halt()
introduced the reverse lock ordering with __ipr_remove():

  Fixes: f72919ec2bbb ("[SCSI] ipr: implement shutdown changes and remove o=
bsolete write cache parameter")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225080628.3586=
1-1-ginger.jzllee@gmail.com?part=3D1
