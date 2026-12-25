Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236463;
	b=gvgE4utRt5Y1mK9lU27ARFVt6AqH/WyMJ8H11PuEVpAqGaebSvaA8acfNlOfoabVpM5y
	 xjk9icYJ/RQes6HeHTSGq1YG7CdBj9faYIbCjubo6AK7w6vvCCAc5yobo00Rg3W/J9ixC
	 P0VToXqYm1oi1neE9qi7OxfnxMXNKjnVagS1FfjhIlLNiHR8pE+tYllch72DWBMcth3Iv
	 ilE3g29Ja1O//CxneGCphDqObusG7Kwgbkkb4WkVM8WNU/KMXZIt5lO8NxDzdc86OAxJI
	 LTGmteo34GCSBw9d4GUdoC/yd0kgUSKK4NdEmnE9bBN7H3zI/lRIU+AzqusmCwjMFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KeXKBgEf+CXN1+l7WJc95cDABqqksZoQIEGNih5M5pk=;
	b=AvB2PnWDhCO/4/VRzLjph0Dt2bIh/BKMoi9SZ4kCilBRy6RLQUKNLR6sr0EYWeODf5y5
	 G2CcuHOjjHPGmHZhGTqwAYki+SGIdJ7Bpw1MDo8sFbD9mW4eckCOain3JrzUGQYNp0pO3
	 0v2pmonMNqZd183Fa46G1/DesrQS8fJT9g9lwCiOtQH6skyW59otZ6gJqwzBMP0W2RV2x
	 YNJ6Q2Vo6aJs9NwwjExy+u/+0sgVLBUgtqtPAuWkiq+s1iw4wTV4Z1pq7nzwdBXBYWuma
	 3XzzAG6Osd3ba7X6F0yx4r0itww8aqQYVVtUx9Q1Dwt8QahVwtypgIBY1eGOPwukKnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JXYlJ/Hi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F711606A31A;
	Fri, 25 Dec 2026 22:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXYlJ/Hi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF7C1F000D9;
	Fri, 25 Dec 2026 22:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236463;
	bh=KeXKBgEf+CXN1+l7WJc95cDABqqksZoQIEGNih5M5pk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JXYlJ/HiZEOLI7iCP6ynxfoVGiu7jPqVareyCBqy7G9vlB0eej4Aub4ff8N+5F0hT
	 fiyoywAaJKTk7rwzkZaVVw13CFl/J02gLDKVQ27XZvgek/ECccKdN6W/5xSaQQYZ7s
	 Qjb6KR+VrXvHBeCKdwFwg4sD9aGAKTkbcD/cUnf1sjovHxvvJ76DlEEOQt85TPLRAo
	 bczFZxeK7FzJQpeQDgshtBdfi07gw21kjVp7iW6Hplc160c5+vVmlnixBbje2K26tg
	 AlBPfC8vcI0S2PEa/KsInucgOdYs/Lpxc6cjuPerOIfYrjNEGvDEfX8UdbUYFlOKS0
	 KRACXcg5+tSbg==
Message-ID: <sashiko-outbox-288483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] scsi: target: core: Allow VERIFY and START STOP
 UNIT from non-holders
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <c03d8043-c7b0-4001-be1b-d5540628c567@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
 <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
 <c03d8043-c7b0-4001-be1b-d5540628c567@gmail.com>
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
Date: Fri, 25 Dec 2026 22:07:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: target: Fixes tag cites 1ecc75869226 instead of
  c66ac9db8d4a
--

commit 10a8376fe2be5b676b3ab79feda6b6ede815c02f
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

> scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
>
> core_scsi3_pr_seq_non_holder() leaves VERIFY and START STOP UNIT to its
> data direction fallback, which lets Write Exclusive non-holders issue
> only DMA_FROM_DEVICE commands. Both are normally sent without data, so a
> registered non-holder gets RESERVATION CONFLICT for them under Write
> Exclusive, and now that the fallback treats unregistered non-holders the
> same way, so does an unregistered one.
>
> The table of SBC commands allowed in the presence of reservations
> (T10/98-164r1, Table 3) allows VERIFY under Write Exclusive like READ,
> and START STOP UNIT with START=3D1 and POWER CONDITION 0h under every
> reservation type. Linux sd, for instance, sends the latter when it spins
> up a disk. Commit 1ecc75869226 ("target: Allow Write Exclusive
> non-reservation holders to READ") let registrants read under Write
> Exclusive, but by data direction, which does not cover these.
>
> List the commands explicitly, for the backends that use the SBC
> emulation: it completes VERIFY without reading the medium and accepts
> START STOP UNIT only with START=3D1, IMMED=3D1 and no load or eject. A
> passthrough backend (TCMU) may use the opcodes for something else, such
> as LOAD UNLOAD on a tape drive, so its commands keep going through the
> fallback. Other no-data commands stay refused: the same table lets
> non-holders issue SYNCHRONIZE CACHE and SEEK only under the Registrants
> Only types.
>
> Reproduced on an iSCSI fileio LUN, initiator A holding a Write Exclusive
> reservation: VERIFY(10) and START STOP UNIT (START=3D1, IMMED=3D1) from
> initiator B return RESERVATION CONFLICT whether B is registered or not.
> With this patch they return GOOD in both cases, and START STOP UNIT with
> START=3D0 still conflicts.
>
> Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holde=
rs to READ")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>

[Severity: Low]
Should the Fixes tag point to c66ac9db8d4a ("[SCSI] target: Add LIO target
core v4.0.0-rc6") instead of 1ecc75869226 ("target: Allow Write Exclusive
non-reservation holders to READ")?

The cited commit only added a DMA_FROM_DEVICE path for registered Write
Exclusive non-holders and did not introduce the reservation conflicts fixed
here. These opcodes have been missing from core_scsi3_pr_seq_non_holder()
since it was originally introduced:

  Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/fef5fe27-c0d0-4588-=
afc4-fea4e30a6811@gmail.com?part=3D3
