/* eslint-disable no-unused-vars */

(function () {
    window.addEventListener('load', () => {
        document.getElementById('revenueForm').addEventListener('submit', (event) => {
            event.target.checkValidity();
            event.preventDefault(); // Prevent form submission and contact with server
            event.stopPropagation();
        }, false);
    }, false);
}());
function updateVolumeRange() {
    const cost = 5;
    const sms = parseFloat(document.getElementById('smsVolume').value);
    showRev(cost, sms, true);

    // let { safaricom, africasTalking } = revenueShareCalculator(sms, cost);
    let volume;
    (sms >= 1000000) ? volume = `${sms} SMS` : volume = `${sms} SMSs`;
    console.log({ volume });
    document.getElementById('smsVolumesRange').innerHTML = volume;
}
function revenueShareCalculator(sms, cost) {
    let safaricom; let
        africasTalking;
    if (sms < 100000) {
    // Safaricom takes 80%(for KES 5 or less) and 50% (for more)
    // AT takes 20%
        safaricom = cost > 5 ? 0.5 : 0.8;
        africasTalking = 0.2;
    } else if (sms >= 100000 && sms <= 1000000) {
    // Safaricom takes 70%(for KES 5 or less) and 40% (for more)
        safaricom = cost > 5 ? 0.4 : 0.7;
        africasTalking = 0.15;
    } else if (sms > 1000000) {
    // Safaricom takes 60%(for KES 5 or less) and 30% (for more)
        safaricom = cost > 5 ? 0.3 : 0.6;
        africasTalking = 0.1;
    }
    const revenue = (cost / 1.392).toFixed(3);
    const cut = (cost - revenue).toFixed(3);
    return {
        safaricom, africasTalking, revenue, cut,
    };
}
function showRev(cost, sms, isVolumerange = false) {
    cost = cost || parseFloat(document.getElementById('cost').value);
    sms = sms || parseInt(document.getElementById('sms').value);
    if (isVolumerange) {
        document.getElementById('cost').value = cost;
        document.getElementById('sms').value = sms;
    }
    if (isNaN(cost) || isNaN(sms)) {
        document.getElementById('table1').innerHTML = '';
    } else {
    // Display breakdown table
        document.getElementById('table1').innerHTML = '<h4>Breakdown of revenue per SMS</h4>                         \
                <table>                                                        \
                    <thead>                                                                                             \
                        <th></th>                                                                                       \
                        <th>Amount deducted</th>                                                                        \
                        <th>You remain with</th>                                                                        \
                    </thead>                                                                                            \
                    <tbody>                                                                                             \
                        <tr>                                                                                            \
                            <td>KES <b id="amount1"></b> is inclusive of <b id="perc1"></b>% government\'s share</td>   \
                            <td>KES <b id="cut1"></b></td>                                                              \
                            <td>KES <b id="rm1"></b></td>                                                               \
                        </tr>                                                                                           \
                        <tr>                                                                                            \
                            <td>Safaricom takes <b id="perc2"></b>% of KES <b id="amount2"></b></td>                    \
                            <td>KES <b id="cut2"></b></td>                                                              \
                            <td>KES <b id="rm2"></b></td>                                                               \
                        </tr>                                                                                           \
                        <tr>                                                                                            \
                            <td>Africa\'s Talking takes <b id="perc3"></b>% of KES <b id="amount3"></b></td>            \
                            <td>KES <b id="cut3"></b></td>                                                              \
                            <td>KES <b id="rm3"></></td>                                                                \
                        </tr>                                                                                           \
                    </tbody>                                                                                            \
                </table>';

        // Cut gov share: 39.2%
        let {
            safaricom, africasTalking, revenue, cut,
        } = revenueShareCalculator(sms, cost);

        document.getElementById('perc1').innerHTML = 39.2;
        document.getElementById('amount1').innerHTML = cost;
        document.getElementById('cut1').innerHTML = cut;
        document.getElementById('rm1').innerHTML = revenue;

        // show on revenue share

        // document.getElementById('safaricomVolumePercentage').innerHTML = (safaricom * 100) + '%';
        // document.getElementById('ATVolumePercentage').innerHTML = (africasTalking * 100) + '%';
        // document.getElementById('ownerVolumePercentage').innerHTML = ((1 - africasTalking) * 100) + '%';

        // Show Safaricom's cut
        document.getElementById('perc2').innerHTML = (safaricom * 100);
        document.getElementById('amount2').innerHTML = revenue;

        cut = (revenue * safaricom).toFixed(3);
        revenue = (revenue - cut).toFixed(3);

        document.getElementById('cut2').innerHTML = cut;
        document.getElementById('rm2').innerHTML = revenue;

        // Show Africa's Talking cut
        document.getElementById('perc3').innerHTML = (africasTalking * 100);
        document.getElementById('amount3').innerHTML = revenue;

        cut = (revenue * africasTalking).toFixed(3);
        revenue = (revenue - cut).toFixed(3);

        document.getElementById('cut3').innerHTML = cut;
        document.getElementById('rm3').innerHTML = revenue;

        document.getElementById('singleSMSTitle').innerHTML = 'Total Revenue';
        document.getElementById('singleSMS').innerHTML = `KES ${revenue}`;
        document.getElementById('totalSMS').innerHTML = `KES ${(revenue * sms).toLocaleString(undefined, { maximumFractionDigits: 2 })}`;
    }
}
