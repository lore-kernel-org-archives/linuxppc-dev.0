Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0E5606A334
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 02:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLKpTEkP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhpS73JGSz2yCS;
	Sun, 06 Dec 2026 13:03:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796522631;
	cv=none; b=Qv1QGJqn5dUiohljKpSUi/vSxtXE3Cr+AVQLsl5FDUJU98uCt6ONIZ6YgAhfghNdxtbF9mcR3mpdWZC9cWaEqCsR3ohjhaEgmNQ/T60b+i2ss4AcVg5c0kasstPYZjK+iRfIj74qoloJG9bQiOgd7EOWOhoC+jFUp8mRk9Ysx3ZUyq8QmLcsWSASepEyRFykrAbsaT1YmuW4L9fXpECgj6YDo6xqFnUYBCLOyLfQAmRpjiF5jQjUfxXE3an9g5e/zvQ6kHnvuH1SjJxIvytjGwM2DFu38Ny9109hsti8MN5s4jwWkceMsuLDhsLEgQGcWdmBSK5uIalG9XAXt1KtJw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796522631; c=relaxed/relaxed;
	bh=lp7ZTwz50fRXWIcbOkmbVDLiThK+uGpOQaeAZST9WRA=;
	h=To:Cc:Subject:From:In-Reply-To:Message-ID:References:Date:
	 MIME-Version:Content-Type; b=KCb789UWThaTkTDEeelmzxwfWRZvKDJnRRsZ0WzCl7qea6cBnkCB5HHzaBRSMFGre/E2NSX6vvP6ppPGB6jbD9vGuNKoYiVFMbEQ8fmlY6NKmbzSTkEvb32bcor5ksecjwq6fkkU8DAeYdbZaOoipgJ4+4Jvpta6VMRH9Zdcxzf7CpOZh4jXURoa30uF4eAtr9z7ETkpZdzCTVxLhSqWGV0O9ndymWbUDW5DvkK+GNp9hTG/og9JDqMcM84/HYld0w9KWI1e1qdjQHR3dZiZ9YvRuexWI118L1YJxUnkOUw365r7qp2KUQl0mlkBZj5xRmk4St2noSZr+YDH0Hj+LQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLKpTEkP; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLKpTEkP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhpS63xC2z2y8p
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 13:03:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40ACD6021E;
	Sun,  6 Dec 2026 02:03:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8011F0092B;
	Sun,  6 Dec 2026 02:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796522627;
	bh=lp7ZTwz50fRXWIcbOkmbVDLiThK+uGpOQaeAZST9WRA=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=fLKpTEkPeLskZ9d3ccJXWIWE3uCueryciRBloudJwkviUs59+fVDW9SXWziHUywKL
	 azr87R82PLa1wPxHEB5mzSdelseBi9ZNwpzF7+rcttND1rut8cVC7o8ZzvSJV9Tswx
	 jcQenlA/7Z0cQ1/3MQ0g5gf6NKJUALeDHeNxwAGG6rBg1aJDhWLfZL+Rsgj1oJ0KWS
	 7CyayzZgXQb4hqT5Q7l3SESymwb4hSK/Jcf9pfiKHsp1wBww5/xGdcNzbxtlRZMqTc
	 LLfAbBbUylfPjFWxjnlUPt/HTIgLk7XNq7dAkD/RxDXESTf6vzhP9Rtt+YjitslVO3
	 6ujUzRTaPjRBQ==
To: davemarq@linux.ibm.com
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,  Michael Ellerman
 <mpe@ellerman.id.au>,  Nicholas Piggin <npiggin@gmail.com>,  "Christophe
 Leroy (CS GROUP)" <chleroy@kernel.org>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Tyrel Datwyler <tyreld@linux.ibm.com>,  Brian King
 <brking@linux.vnet.ibm.com>,  Brian King <brking@linux.ibm.com>,
  linux-scsi@vger.kernel.org,  linuxppc-dev@lists.ozlabs.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v21 00/13] scsi: ibmvfc: make ibmvfc support FPIN messages
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
Message-ID: <yq1a4mjdv2j.fsf@mail.kernel.org>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
Date: Sat, 05 Dec 2026 21:03:45 -0500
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Dave,

> This patch series adds FPIN (fabric performance impact notification)
> support to the ibmvfc (IBM Virtual Fibre Channel) driver. This comes
> in three flavors:

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen

