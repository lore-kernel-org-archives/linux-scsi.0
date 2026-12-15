Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348737;
	b=pYNzbIFIIJ4efq28HqQlQ0jBxN/LbEDsbfmgkNTMgOSmjvZqELpc7UA4ZZgJQpTcW2ZZ
	 0QFjQjACEvN2+79k+B9GqPAaLLAtuZYxfpO5mA0g2ezEYZahqw5eaX0BIyCWddSyWeFVl
	 vQZlaLAnHWqXeymbeUyNTdtFMrFsL1ZbLQhwTyaaBR9R0oTUDZE0GhlMoatfV1ai5ENlm
	 f+CX/7z1AnUV3XyV2YpAzy/a49FF6wwwHqAPwBab4d6pgGbOSpeR4OUMvq3StQNAs4Z97
	 +z2qyjwg3J4kr7+gS/z228L4fOVbQaL72OXF14Vw7Edx4p8XSYmkMoz8/eeWdHeUjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q0xd2BB5U+555JK/iVI+7QzBwL+zmW31mwFviMvHD+k=;
	b=g+mBd99nwN81MP2yZWsITK2aZ0IYSZ2pRlS614hB20QnwKm7/EHuUt4vwRFLDhDvT8JJ
	 JTnRqMhULBCEeCI/boWtYd2PJ00WCd2P/YghdH11+QArXqDTFmq+d20ULP1KBr0yOiuzc
	 9F7lbqoRuQaGMb83XwwEyB1n3QlVWlXbqwkJFpMzgQythHKmKi/zuGr2SIK7v4ph1WVUt
	 wDhLJzumz7jArI93e56I99enwgtZ02/WxpM96S3PP2e7PWgl1nXoZ0CXoH8TvHiYbFM2W
	 nHmUhQYkqnxCKidTHOldktSRwoA/z/Lf4lDci1uZ0BySwjitGrLgcVIbFXZcL/z4WJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWjOYMZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDB6606A324
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 15:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWjOYMZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96AB91F00936;
	Tue, 15 Dec 2026 15:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348737;
	bh=Q0xd2BB5U+555JK/iVI+7QzBwL+zmW31mwFviMvHD+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GWjOYMZ5ON0Q96NpwQ23fl3hHukhkwH17GyxsfnJEQAUipMyjb9/4Mq1qPZSJkcO2
	 kASe6pSmm4oLqn5VJMkvAmGP1b81hMJBqKbBI+TlrPTtaxhqpELN+De8paISTfUFql
	 4anul2/E8BgWi6+0bxjrwdj2Z49KARS+HyAwS5k43znCsoF9P69L+zZVuPyW2uI6X1
	 v7sQ0YujYTEPHcmL2r06LX6dExUW/mWT99VotWjHIGo/adbqF9iIGiostvkWaOwLnx
	 9RdDfLoowfsjRWEgPHVCvfoHv3Kel+vr78nP5Ja4PQsBJiP6lPUsjJTMxap68fOdUl
	 MrY0gBwRAx95A==
Message-ID: <sashiko-outbox-270967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: scsi_debug: Check the device type for
 single-definition opcodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Evans" <pevans@redhat.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261215-scsi-debug-devsel-v1-1-fa6c49022506@redhat.com>
References: <20261215-scsi-debug-devsel-v1-1-fa6c49022506@redhat.com>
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
Date: Tue, 15 Dec 2026 15:32:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: scsi_debug: commit message omits rejected opcodes and
  overstates RSUP
--

commit 5ca041bb36a98b61a44bee5b0d967c2d89e58803
Author: Paul Evans <pevans@redhat.com>

scsi: scsi_debug: Check the device type for single-definition opcodes

This commit checks the device selection mask devsel in
scsi_debug_queuecommand() for single-definition opcodes and returns
INVALID COMMAND OPERATION CODE when the device type does not match.

> Check the mask for single-definition opcodes too, and report INVALID
> COMMAND OPERATION CODE, as is already done when no attached definition
> matches. Command dispatch then agrees with REPORT SUPPORTED OPERATION
> CODES, which already leaves these definitions out. The other
> single-definition opcodes limited to some device types are now rejected
> on the other types as well: LOG SENSE, READ CAPACITY(10), UNMAP, WRITE
> BUFFER and COMPARE AND WRITE on tapes, and REWIND, READ BLOCK LIMITS,
> LOCATE(10) and FORMAT MEDIUM on other devices.

[Severity: Low]
Is this paragraph accurate about the affected opcodes and REPORT SUPPORTED
OPERATION CODES?

opcode_info_arr[] has two more single-definition DS_NO_SSC entries that are
now rejected on tapes: WRITE SCAT(16) (opcode 0x9f, sa 0x12) and ATOMIC
WRITE 16 (opcode 0x9c).

Also, in resp_rsup_opcodes(), single-command queries (reporting_opts 2 and
3) set supp =3D 3 without checking devsel when req_sa =3D=3D oip->sa on an =
FF_SA
root entry, so WRITE SCAT(16) is still reported as supported on tapes even
though scsi_debug_queuecommand() now rejects it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-scsi-debug=
-devsel-v1-1-fa6c49022506@redhat.com?part=3D1
