Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C54606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tds+h8/s
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl2Mc5wRWz2ySb;
	Thu, 10 Dec 2026 04:07:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796836060;
	cv=none; b=ZTb0jO75/qYv3+nT1QPh1jD3R1AZtFgvqJT6uwlzEbv9i5NDH5y7purfo709THtavemIJf+YAUf9PJC/3oH3b5JcopRv0Y1NeB0bnmvojPzCowxS9/JNxQbnjgbuiUlGVmsUUsqmMoa01VG/pheFcLjFkHVnHuy4vpZfXNN9hYvI1NYJtfFbdTUxnVFbYFsAdd+o7eJGENItDAgjNwBGg5XGHNf50dPc8zlb1GmPTKHODE5uP6odLhL5FZsDSYacYkLzZ2MisjLJMtwJFuXkkgjVhbqVM1Kw4te/Fv0ytZDRZ8FckpvUSKgbUcY/nOHaekxLti+BUNFMRkDaWVudvw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796836060; c=relaxed/relaxed;
	bh=QP0GgGmN0SJvjas9GRSj2W6zCyBnXf2HWAUVrZtxwsA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=VLIkzb2W9eWibKwqdFpoImaFTznYMepjzMzQPIUWC6fuDBWiLthdE6EQExhWXBYxNOsc6N6ioJZRe3fWK7NSUO+PqM//PV36z+Nk3b6KAEMpCE+YVfr+YnU0FxAni57kEuk8yDVdXmKskfVG986YhqL6wCkCfQZ8EK1y9nfNptbLlMAhE68VDHO1RYZKbraayuMQmqrKO0g6Leln/yqVT0NS72OBSMjwdyscLWcp0QQVR0YuHmHt2CQ2uL9a+89hJ47y8fT0iydnWbWZg2O4A7AvTeoBgzF5IiPojc/DEfIVTGG5q1wA0NAGMhzUtccULemNHr/LmgBVT70N0KAR4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tds+h8/s; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tds+h8/s;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl2Mb60Dtz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 04:07:39 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 329A0416F9;
	Wed,  9 Dec 2026 17:07:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E3F1F00A11;
	Wed,  9 Dec 2026 17:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836057;
	bh=QP0GgGmN0SJvjas9GRSj2W6zCyBnXf2HWAUVrZtxwsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tds+h8/sNdr8LAfAK4LX7KCW0hn4O+nOFREPwRR3LfjugXRX8qbZLu1Z3XleUwel9
	 4i1+J/JMBoSk/1rhVcV+0Aw/ZrUQz7bZCmtFmgSeAlejVHb+yOeEExu2Hpk+G5L4eY
	 rN4KoUXxVl52176zemRwModYuhp8w/mm6BbioDwugTnkMkLiM3j4/dGGl3JHYDGOn5
	 V0xWRWNqknbEpyQPTjm05KZMNmlHcsuLisji5VARWcausTYJZPN3TsVCpjrKEHDKF2
	 2WK92i4BmSBfcw8CTqpqF+7sOZsuYLyX97hHSC9pGsvcyfvPOBYyA9vQ12dMS6o3nk
	 EJ/AXOXTgLAjA==
Date: Wed, 9 Dec 2026 18:07:31 +0100
From: Thorsten Blum <blum@kernel.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCH v2] macintosh: ans-lcd: add missing MODULE_DESCRIPTION()
Message-ID: <axmK04TTnxtU0PtQ@kernel.org>
References: <20261124180642.2867269-1-rdunlap@infradead.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124180642.2867269-1-rdunlap@infradead.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 10:06:42AM -0800, Randy Dunlap wrote:
> Add missing MODULE_DESCRIPTION() that is now required since
> 6c6c1fc09de3 ("modpost: require a MODULE_DESCRIPTION()").
> 
> WARNING: modpost: drivers/macintosh/ans-lcd.ko: missing MODULE_DESCRIPTION()
> 
> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> ---
> v2: add commit that requires MODULE_DESCRIPTION (Christophe)

Reviewed-by: Thorsten Blum <blum@kernel.org>

