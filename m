Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2A1606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmbBWZ0Q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpMRm0XChz30NF;
	Tue, 15 Dec 2026 14:07:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797304067;
	cv=none; b=f9FhdHemHVrNQRtFRtYBgISoVtHZ0nlevqBgH9L6HRDm9SpK0tYd+2j57Lpj5KHwZQtm259nV/T8qRASLS9fjOQalgosrHMlbT73FxElxXYC0f6cJYXbk1lHVNr18x2zsRPBeSjvT3qFJWgprDDgm2ETfj62/sVafGdc/yI+1d+beljNbhvnsycmFJeZxcMpOUzEFihKaP9v+dEJMPBUIYqqZHJ66h3adUZ2p2ceLt8Ou2NH1ZRHB9l8h91eVXkrl9ymAwdnQWmugecMD7J3N6BOHpiS9P4wECVwbzmuapzyLPoI2dAui1pZvYwLWPt+sR6goxl1vNkF1dfukbhnnw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797304067; c=relaxed/relaxed;
	bh=jDyeNzdPqQ6Fd07kzYT/+b17M/WjmGfeYg8fzLjR9cE=;
	h=To:Cc:Subject:From:In-Reply-To:Message-ID:References:Date:
	 MIME-Version:Content-Type; b=DRpQb1dB70QiaKj/arnuD51ZFtvik1aZ7rsCtn+Cw+tQdV/Q5RP4Z8TATKuVxfTWeLYFXsLs7TyJwG+xnBAsBlxf/ZIW09CmVhGhyIocZ1jnCzAj0eDtirqtXCzGThUNg49bcKsgh9RrFWU41i3rZUOyZtYm+GESjebrEfee1M0m8/2juWH9XDgVdmWVg4IwIQM8LdlgSKpIa7pPzSqec27leYdO7TxB+n7myZFyNI9+smt0AYHhjWRUwwNq3ndAtvfNFmxqizveJq8tR4g2aPcJ3m4DqNApEFiMOTlu6/+Sa9OiCRyduNIUpTO5QOPpx40XZNE7KnXNYu6D5kBKVQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmbBWZ0Q; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmbBWZ0Q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpMRl2bQGz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 14:07:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 425B260F39;
	Tue, 15 Dec 2026 03:07:44 +0000 (UTC)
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
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Raman,

> The ibmvfc driver exposes its internal trace buffer through the sysfs
> binary attribute /sys/class/scsi_host/host*/trace. The attribute is
> created with mode S_IRUGO (0444), so any local user can read it.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen

