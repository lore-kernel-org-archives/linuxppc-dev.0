Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5BE606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 02:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDGZL6xI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyLbf6WX4z2y2T;
	Mon, 28 Dec 2026 13:57:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798426638;
	cv=none; b=YhEzAg/a8xa1hLouRIaBoK4DGbXjPhmNK3gC37CHoHgb61Pwq05uuTe8us3XxbJydnW9rThWIbLl4cDbGI60Tm9WdyLVBpRctJ8MsDDEhpn9uAHp+x/iYfB87kjwfJ1BhPbARbCdV7B37LBazsiPd4dajy0gHuahaudLHkf27Rtosnc3NxN8skG8+MFu/w/IEFFw5CVYIsum8Pvbi8a/EYrwpJO/095A7+BwVmMYHEoxYZV9f8ziGmUoNPEKwarTLa0vB8jwTma87KCVn+DcxwVMbC7E+FKWPSgVujbrX6PWDlzxMoGbbqdR0uPXeChn9e8cABUkPWs5Bn24AQkpdA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798426638; c=relaxed/relaxed;
	bh=o1jjEEOtl78EqRPDbih1PMGFjc2FI8q9ubrOEImfHP4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=GheqW2SFjej/FVXfQpXHhbOpG2toMYGl4cUKFysKFtQeF23+TngKb3M8xdnqRGLAW0TuJngQI23WsuR9ZeW7dDKJwJ8VbOegMh3BqpsXNX1AlGn/QQtWHZjxPP7ECdOzlu3FlnkAjxJQV2JEerhLe0Kbp/++DU2NTsULp78dR7Hi2PTt5RJmICm1Xod8mevPBGDB6792Ug8KgS2CXBTQ/Mq37IvG8HaoS5nZTUxU2BavnVuON3TYZmlJXKNCqPeeIUCfaKeAyAGRcNJ3kH4iz95RjZabvJYXcVxEvYz8D9Jowo97cdw17TRv6CjdVWjmMxqIH8/2HvKNYPgXj37K7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDGZL6xI; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDGZL6xI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyLbd6yc5z2xly
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 13:57:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA95D60F10;
	Mon, 28 Dec 2026 02:57:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7D91F000DA;
	Mon, 28 Dec 2026 02:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426634;
	bh=o1jjEEOtl78EqRPDbih1PMGFjc2FI8q9ubrOEImfHP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDGZL6xIoyi1M8fJNLiax+x0BRFUOf40/2ICFwkJt+Y6khzIXdB4s8n+l4ab+dbwT
	 chJsam6XpaLNPyjU9C0VfvtVU3xOWBgiiYarHvUPSOrPAREBPKhhH6sF3bRSwis1Dn
	 y0ZfjrB1QxbK31+iSfzkgdmxFslfK+Yy+KgSMYYNxwZWlj/2HH9lnlITxmOCakA7aV
	 tE3L8YAFGcWqMf1DPDZtYWsNJ4TXfBDIcfSVTmTQ6ZP2UjWh9IKh0kvSmIL2kuDG13
	 x9NhhpSLsEWkuYNtNp1ifaHNsKxFDpv3xTTdk00WJ+OuxQKBTgXV/tjuCwIRnjBm0d
	 GYibreUQzwvHQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Tyrel Datwyler <tyreld@linux.ibm.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	Raman Singh <raman13@linux.ibm.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] scsi: ibmvfc: restrict trace attribute to root
Date: Sun, 27 Dec 2026 21:56:48 -0500
Message-ID: <179788642734.1776527.2588026560017164728.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209114744.281053-1-raman13@linux.ibm.com>
References: <20261209114744.281053-1-raman13@linux.ibm.com>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 17:17:44 +0530, Raman Singh wrote:

> The ibmvfc driver exposes its internal trace buffer through the sysfs
> binary attribute /sys/class/scsi_host/host*/trace. The attribute is
> created with mode S_IRUGO (0444), so any local user can read it.
> 
> Each entry in the buffer is a struct ibmvfc_trace_entry, and the first
> member at offset 0 is the raw struct ibmvfc_event *evt pointer. Reading
> the file therefore hands unprivileged users 64-bit kernel virtual
> addresses. Disclosing these addresses weakens KASLR and makes other
> kernel exploits easier.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: ibmvfc: restrict trace attribute to root
      https://git.kernel.org/mkp/scsi/c/5c1f4bd525a2

-- 
Martin K. Petersen

