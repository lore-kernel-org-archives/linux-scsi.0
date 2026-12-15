Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304064;
	b=KAdA37us057vgvAxyRO61XuYHhuDUvP/Xcw7WlPJ6uVruME+x1fKBRG6lLsalpfFyTTC
	 BmKwml0vd2aZKTBvwZ0FJke6FvwRsdi1jHK2poOdZHD40o+jnuGF89Rn0JCwwvv9PqpLl
	 0JWYuIYiY0dtQtNfj4cf0Tgu1HAJ5hCFVAFsjIhYaF17fgFHWrORO0S7kKQ9oNGaUeQGu
	 goybq8zVAjuSNboWIWnfz1xZJe+GuINFNzQzqj1uCQ0DV9P+AvPDUF5FLbzt2wuJQTdgp
	 HzU1ip3w1a1ntlps4PUr7Jfxk+tSf4bNvzMHhI4hz06eerpBo+vqvR6yTl+VyUSzecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304064;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=jDyeNzdPqQ6Fd07kzYT/+b17M/WjmGfeYg8fzLjR9cE=;
	b=bzCm9olTNmQlwnN3DpDUawzLQKOCqfYDs1ZSeE4G3YQak8pcH4WzBiN/OyDZay8J0rYK
	 qjfDWxsBrl3UiS+UrwEeqUsBf5BzmR0dnhUv+kzlhOR6MZqaebz+0l20Kny4DMmzWPjre
	 4E0/EGm0N0bms45yxEHVexERhusaEcpiLsoHS1mReuxkB9J8IKGlgn+undc27irpAJwZl
	 pUopi8jRUKc/M3v992qlj7u6Zhh3bnYzWB987w5vULJOUlz4t+mh/l2s+uBtyglThCx6n
	 PlvAK/AExcpAlDWlGHFvCbReMLNIEDY70m2A8zVuR7FWc3kgDwh2ARqpSf/rxRp5jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmbBWZ0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C284606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 03:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmbBWZ0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9C51F00936;
	Tue, 15 Dec 2026 03:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304064;
	bh=jDyeNzdPqQ6Fd07kzYT/+b17M/WjmGfeYg8fzLjR9cE=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=DmbBWZ0QtxiUMj9KeSv4y7i9iCrNa6J3XJL8m+JVRpBvFmPJ2Dh6nj+lagOu8n0I3
	 QXbELa72KUGl5V85kLqPUbHtqg4q3msGdy5Zl7GeFVJYSqCXXD23brTEaCTOUbcLs0
	 hdUvVe27Lt48Jkqp1m7U/UrEROPyei9D8lthp4o8g0BZYje8xOZ3K8w3vKt0SoeFjG
	 jkr7UqjDO7B5ercBttD9WjX0ni+lia97TMROoYLT7SZgEi4oitWnlqNMhi+O+UynsO
	 RMOcrS1HkZ/lqC/vwQWJIyNHyYVBzmX3LLR1GtbkHvIaqKWIjF83dt8toM5DhTpCMj
	 JQRoGpdjnHTEg==
To: Raman Singh <raman13@linux.ibm.com>
Cc: Tyrel Datwyler <tyreld@linux.ibm.com>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K . Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,  Madhavan Srinivasan
 <maddy@linux.ibm.com>,  Michael Ellerman <mpe@ellerman.id.au>,  Nicholas
 Piggin <npiggin@gmail.com>,  Christophe Leroy <chleroy@kernel.org>,
  Ritesh Harjani <ritesh.list@gmail.com>,  Shrikanth Hegde
 <sshegde@linux.ibm.com>,  linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] scsi: ibmvfc: restrict trace attribute to root
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261209114744.281053-1-raman13@linux.ibm.com>
Message-ID: <yq1wlpb6y2y.fsf@mail.kernel.org>
References: <20261209114744.281053-1-raman13@linux.ibm.com>
Date: Mon, 14 Dec 2026 22:07:42 -0500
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


Raman,

> The ibmvfc driver exposes its internal trace buffer through the sysfs
> binary attribute /sys/class/scsi_host/host*/trace. The attribute is
> created with mode S_IRUGO (0444), so any local user can read it.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
