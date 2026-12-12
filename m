Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 07:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxRksEpj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmdv94f64z30WF;
	Sat, 12 Dec 2026 18:52:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797061925;
	cv=none; b=B65zaEFS66qE3q1wTHZqaPzPXQ4aMILeO7pIm5KZxz2egm+6buUfEhjqrXjQi/EExBBb6OdM9YE22jbKB0OCPXghgSixnjP63TxJhuABfKmLeqA/CwtmlhFQ1cU2GUFA7gbWnM7ugrF7WYRQLbQbB9v8FLgX+BLvyavSQ55qRGsDZcZ47eKgUBB/BZJJqLnFo/eNC4Q2pM1WPLkkB3Qu2ymR5m4hgl9w0K0bUUIP5fBDgr5s6kZvA6ItmlJIf4DVgfu80g/bqGnWHsOdltvRwHLTXLsFG7e7Xzmss2oPA4VyxK4+M4Ita4Z4z3mER6O1aqHofHzyV62Q8cpUb45j9g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797061925; c=relaxed/relaxed;
	bh=F23RC8gGMMPEion87z70/vxL5/c2aOI454oC3iOX34c=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=bw1SwWtXYvf1mKB6/idsfX2Gkh07M9mKqF6Dow2HgzhV5HpMS/DpMozzezx+wOBF84s1Zs6Qgnt6r/AvXedAzHhOZ9OUATfF0//5NLslDLIT/ou44l1lIO2O6TytsK3hHoUjNjA/p2H9PKRdWqVOvPfKmRB8U9EZeClcPGe/7FcsvUGZEJZntWNk6BqZNgBFP40UULUkJpBHR1xTK8BZL6zjs1glYbrTsfWgPrYqP16dTfvhs3GsbjSOaSx5LdgOSQgQ0XWriCla5kiqunmaMc29YxABDNjJ7Y4/H4wtPMc3IZy6jQKSwmkhYjxTnl9Okg0xw/jR3aGbz45JjiLyQQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxRksEpj; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxRksEpj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmdv86sYMz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:52:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A7EEF41483;
	Sat, 12 Dec 2026 07:52:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8BE1F00936;
	Sat, 12 Dec 2026 07:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061922;
	bh=F23RC8gGMMPEion87z70/vxL5/c2aOI454oC3iOX34c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kxRksEpjuAhLnF+mAVbTuSxObPbMkhw+8nT4v47KL8JqgD/bXiJYexyi7krDyBt8H
	 747oTtM6kw208P1eS75EceFGJu8o5hY+ERFtUIrvGGctsZaYofQWidGqWb+0eogdsz
	 m/ecbx5p9bJp5giFTwLXBNYAEqjlPgILC3HaABnfxAWru7OSAKFgKiqaJ5OsDwHF1n
	 a4SmG3x2aB8vLKCdFOXqUcF1XI0+6FapHrDCudrzpUQQ2+qd5olSwH1iBQyhykzmFy
	 ObPaypIG27sXXqD5om5a7p7CYbTeFoJlt91rKIS4DPR55Q/6txvII5ugo/2DEFo21K
	 U8ITUmo+cdLeA==
Message-ID: <31eafe38-4950-4da7-9b60-33861d6c6845@kernel.org>
Date: Sat, 12 Dec 2026 08:51:57 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] macintosh: macio_asic: fix macio_add_one_device()
 kernel-doc
To: Thorsten Blum <blum@kernel.org>, Rosen Penev <rosenp@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, open list <linux-kernel@vger.kernel.org>
References: <20261004234025.524281-1-rosenp@gmail.com>
 <axvhm9HUXIvQF4_5@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axvhm9HUXIvQF4_5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 11/12/2026 à 12:42, Thorsten Blum a écrit :
> On Sun, Oct 04, 2026 at 04:40:25PM -0700, Rosen Penev wrote:
>> The kernel-doc comment for macio_add_one_device() does not describe
>> @parent and @parent_res or the return value, and describes @in_bay as
>> a flag although it is the media-bay device the new device sits in.
>>
>> Document the missing parameters and the return value, and correct the
>> @in_bay description.
>>
>> Assisted-by: LLM
>> Signed-off-by: Rosen Penev <rosenp@gmail.com>
>> ---
>>   drivers/macintosh/macio_asic.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> Reviewed-by: Thorsten Blum <blum@kernel.org>
> 
> If applied, the earlier version of this patch can be marked as
> superseded in Patchwork:

Thanks for spotting this.

Regardless of application, I set it to superseeded. We only keep latest 
version in Patchwork.

Christophe

