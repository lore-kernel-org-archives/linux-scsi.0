Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409769;
	b=FlhF5mh4QAgbAy2Za3PPRzC18V0AUVjt4evr/aDIBUG4miof51oezlXAmDABtF3Bmpok
	 lMm68n6LAsM/zkVpB849QyQaiVSwWC9/ImyOF8+yS1S1sMIsS52muAvLM3Jp8cHT9Pddz
	 bZx8PE2uqWjHQ+M8Bi+hLr128cpokT4Wba/dLz8GRmezuADNycT42vBevTQyArJ47vzFw
	 hqZ2TpZkkjn2eNcaZxl2wJlpwC0+b/dUXdDSmp6TStQPCllg3ZJTGGbRSNW8Qk1eaQshu
	 xMubdtgRhQjAwq1B2KxYGGSPiw+tftWch6rvF4JOWONmXzUt8dqkGiTRPLdaQVoa1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409769;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=TXRs2+0DvF/+5S/Wu8Gc6trQxOkHhPp126Nw5oJraWs=;
	b=AE8FX3cGoPsC8JyKIXdD57Tf8mnvKPEB6o6Gjm5I65fT834hduNUN1sAgzLQYc2EGctM
	 klNM8YEvPOqJ5kzBGzsLYqqRRTqFjxGFYmP+ogpmzATUBNYekT69tkSJqREjTPKgs7LFM
	 SMm3oKxyimzxo36DbfugCj7B/yRFXwiRfUDChEcxlCPzvY74W+Ioj/5oHVJcJQEmhEcBq
	 qFBbUKESZTwNyIBxMD2uNNiO22ov6WxfhoFrbOrXRvZK29U5IR7rj8bL5BHoDzE62hqbi
	 t0VUbcqdkuokaDfugPZXEqEtdSbHlaD+EjFmn7Dvz45LlgBEc5DtMmdH0VqTesXRnAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNGL5OiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB51606A31F;
	Sun, 27 Dec 2026 22:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNGL5OiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B8C1F000D9;
	Sun, 27 Dec 2026 22:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409769;
	bh=TXRs2+0DvF/+5S/Wu8Gc6trQxOkHhPp126Nw5oJraWs=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=BNGL5OiPrw55UMssMDP64uTNXls+lkAIoGWAXyGzOg17TZSE5Mv2FU4JLbfW0A/sK
	 lUGLUOz4oZeVqHoqiXxg0sAfvDl+P0HfUhL+w3ryJk7eErEzhcnVyGuD4uM30tOW2f
	 FGHOOIVfS/TqZGwnz6iWcyZhSxBIdhYw3RcvhPBgxRnf8nuj+dYTGyWZE2F//TdHbm
	 ppiW632VsfUhxPvWsJgnxp8HhhzRFsHmOzcUz8pn1cyWbY1bIbM3AoXxiR4uY9PCGs
	 ObPM/xomDZpwYSMAMSovym6N+/7yFUoKhgBdFtBB7WdzbjvbsCQh53R0lB9OxDQJcj
	 Lac9yAR12OIQA==
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Martin K. Petersen" <mkp@kernel.org>,  Mike Christie
 <michael.christie@oracle.com>,  linux-scsi@vger.kernel.org,
  target-devel@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: target: alua: Skip grace periods on LUN add
 and remove
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261221140324.66573-1-qiliang.yuan@linux.dev>
Message-ID: <yq15wwetlnp.fsf@mail.kernel.org>
References: <20261110-bug-target-alua-lun-gp-v1-0-127a46efdae9@linux.dev>
	<20261221140324.66573-1-qiliang.yuan@linux.dev>
Date: Sun, 27 Dec 2026 17:16:07 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Qiliang,

>> Creating or removing a LUN through configfs attaches it to, or
>> detaches it from, its ALUA target port group, and both helpers wait
>> for an RCU grace period afterwards.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
